SELECT DISTINCT author_id as id/*(If Author 5 views their own articles 10 times, SQL sees ten identical rows of [5]. DISTINCT squashes them into one single row: [5].)*/
FROM Views
WHERE viewer_id>=1
AND author_id=viewer_id
ORDER BY author_id /*(This sorts the final list of author IDs in ascending order)*/
