import json, sys
def check_movie(movie_lst, movie):
    for m in movie_lst:
        if movie.lower() == m.lower():
            return True
    else: 
        return False
def main():
    
    info = []
    
    valid_movies = []
    
    with open("movie_titles.txt") as file:
        for line in file:
            if not line.isspace(): valid_movies.append(line.strip())
    
    filename = sys.argv[1]
    with open(filename, "r") as file:
        data = json.load(file)
        reviews = data
        
        for review in reviews:
            title = review['movie']
            end = title.find('(')-1
            title = title[0:end]
            if not check_movie(valid_movies, title):
                continue
            
            important_info = {
                "movie_title": title.lower(),
                "is_spoiler": review["spoiler_tag"],
                "text": review["review_detail"]
            }
            info.append(important_info)
            
    with open("reviews.json", "w") as file:
        json.dump(info, file, indent=4)
        
        
        
main()