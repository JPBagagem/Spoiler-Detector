import json, sys

def getSpoilerMovies(filename):
    NSpoilersMovie=dict()
    with open(filename, 'r') as file:
        data=json.load(file) 
    for id in range(len(data)):
        title = data[id]["movie_title"].lower()
        if data[id]["is_spoiler"]:
            if title in NSpoilersMovie.keys():
                NSpoilersMovie[title]+=1
            else:
                NSpoilersMovie[title]=1
    return NSpoilersMovie

def main():
    
    threshold=5
    File=str(sys.argv[1])
    filename = f"{File}.json"
    SpoilerMovies=getSpoilerMovies(filename)
    goodMovies=[movie for movie in SpoilerMovies.keys() if SpoilerMovies[movie]>threshold]
    moviesCharacter=set()
    with open("movie_titles.txt", 'r') as file:
        for line in file:
            moviesCharacter.add(line.strip())
    movies=set(goodMovies).intersection(moviesCharacter)
    with open("movies.txt", 'w') as file:
        for title in movies:
            file.write(title+"\n")

    print(dict(sorted(SpoilerMovies.items(), key=lambda item: item[1], reverse=True)))
    lessSpoiledMovies = [movie for movie in SpoilerMovies.keys() if SpoilerMovies[movie]<11]

    with open("addSpoilers.txt", 'w') as file:
        for title in lessSpoiledMovies:
            file.write(title+"\n")
        
        
main()   