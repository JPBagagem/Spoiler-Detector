import csv

def main():
    
    titles = []
    
    with open("movie_titles_metadata.tsv") as file:
        tsv_file = csv.reader(file, delimiter="\t")
        for line in file:
            title = list(line.split("\t"))[1]
            titles.append(title)
        
    for t in titles: print(t)
main()
    