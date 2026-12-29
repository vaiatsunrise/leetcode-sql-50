SELECT patient_id, patient_name, conditions 
FROM Patients 
WHERE conditions LIKE 'DIAB1%' 
   OR conditions LIKE '% DIAB1%';

#LIKE 'DIAB1%': Finds codes at the very beginning of the text.
#LIKE '% DIAB1%': Finds codes appearing later in the text, separated by a space.

