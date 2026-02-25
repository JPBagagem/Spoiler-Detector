def main():
    with open('spoilerMovies.txt', 'r') as file:
        moviesSpoiler=set(file.readlines()) 
    with open("movie_titles.txt", 'r') as file:
        moviesCharacter=set(file.readlines())
    movies=moviesSpoiler.intersection(moviesCharacter)
    with open("movies.txt", 'w') as file:
        for title in movies:
            file.write(title)


if __name__ == "__main__":
    main()