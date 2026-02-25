import json, sys, string, unicodedata


def contains_unicode(text):
    for char in text:
        if ord(char) > 127:  # ASCII characters are in the range 0-127
            return True
    return False

def wordNormalize(text):
    normalizedText = unicodedata.normalize('NFKD', text)
    text=''.join(c for c in normalizedText if not unicodedata.combining(c))
    for char in text:
        if ord(char) > 127:  # ASCII characters are in the range 0-127
            if char=="\u00A1" and f"{char} s" in text:
                text=text.replace(f"{char} s", "")
                continue
            if char=="æ":
                text=text.replace(char, "ae")
                continue
            text=text.replace(char, "")

    return text

def main():
    stopWords = ["a", "an", "the", "and", "or", "but", "about", "above", "after", 
                 "again", "against", "all", "am", "are", "as", "at", "be", "because",
                 "been", "before", "being", "below", "between", "both", "by", "could",
                 "did", "do", "does", "doing", "down", "during", "each", "few", "for",
                 "from", "further", "had", "has", "have", "having", "he", "her", "here",
                 "hers", "herself", "him", "himself", "his", "how", "if", "in", "into",
                 "is", "it", "its", "itself", "just", "me", "more", "most", "my", "myself",
                 "no", "nor", "not", "now", "of", "off", "on", "once", "only", "or",
                 "other", "our", "ours", "ourselves", "out", "over", "own", "same", "she",
                 "should", "so", "some", "such", "than", "that", "the", "their", "theirs",
                 "them", "themselves", "then", "there", "these", "they", "this", "those",
                 "through", "to", "too", "under", "until", "up", "very", "was", "we",
                 "were", "what", "when", "where", "which", "while", "who", "whom", "why",
                 "with", "you", "your", "yours", "yourself", "yourselves"]
    File=f"data/{sys.argv[1]}"
    words=set()
    countComments=dict()
    maxPerMovie=18
    data=[]
    for filename in [f"data/{file}.json" for file in sys.argv[1:]]:
        with open(filename, 'r') as file:
            currentData=json.load(file) 
        for id in range(len(currentData)):
            title=currentData[id]["movie_title"]
            if len(currentData[id]["text"])>625:
                continue
            if not title in countComments.keys():
                countComments[title]=[0, 0]
            is_spoiler=currentData[id]["is_spoiler"]
            if countComments[title][is_spoiler]>=maxPerMovie:
                continue
            if countComments[title][is_spoiler]!=countComments[title][not is_spoiler] and countComments[title][is_spoiler] + 1 !=countComments[title][not is_spoiler]:
                continue
            countComments[title][is_spoiler]+=1
            comment=str(currentData[id]["text"]).lower()
            comment=comment.replace("\n", " ")
            comment=''.join(char for char in comment if char not in string.punctuation)
            if "http" in comment:
                comment=" ".join(word for word in comment.split() if not "http" in word)
            if contains_unicode(comment):
                comment=wordNormalize(comment)
            comment=' '.join(word for word in comment.split() if word not in stopWords)
            if len(currentData[id]["text"])<5:
                continue
            currentData[id]["text"]=comment
            for word in comment.split():
                words.add(word)
            data.append(currentData[id])

    moviesWithVerySpoilers=[title for title in countComments.keys() if countComments[title][1]>3]
    data=[comment for comment in data if comment["movie_title"] in moviesWithVerySpoilers]
    with open("data/movies.txt", 'w') as file:
        for title in moviesWithVerySpoilers:
            file.write(title+"\n")
    #print(words)
    print(len(words))
    with open(f"{File}Simplified.json", "w") as file:
        json.dump(data, file, indent=4)
        
        
        
main()   