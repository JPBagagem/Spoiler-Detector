import json

def main():
    fileName='part-01.json'
    with open(fileName, 'r') as file:
        data=json.load(file)
    movies=set()
    for movie in data:
        title = movie['movie']
        end = title.find('(')-1
        movies.add(title[0:end])
    with open("spoilerMovies.txt", 'w') as file:
        for title in movies:
            file.write(title.lower()+"\n")


if __name__ == "__main__":
    main()