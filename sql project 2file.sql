use pet_adoptions;
  
#Intermediate Level
  
#Q6. Find the total number of pets in each shelter city.
SELECT ShelterCity, COUNT(*) AS total_pets
FROM pet_adoption_related_dataset
GROUP BY ShelterCity;

#Q7. Find the average medical cost for each shelter.
SELECT ShelterName, AVG(MedicalCost) AS avg_medical_cost
FROM pet_adoption_related_dataset
GROUP BY ShelterName;

#Q8. Display pet details along with their shelter information.
SELECT p.PetID, p.PetType, p.Breed, r.ShelterName, r.ShelterCity
FROM pet_adoption_data p
INNER JOIN pet_adoption_related_dataset r
ON p.PetID = r.PetID;

#Q9. Find pets whose medical cost is greater than 500.
SELECT PetID, ShelterName, MedicalCost
FROM pet_adoption_related_dataset
WHERE MedicalCost > 500;

#Q10. Find the total applications received by each shelter.
SELECT ShelterName, SUM(ApplicationsReceived) AS total_applications
FROM pet_adoption_related_dataset
GROUP BY ShelterName;

#Q11. Find pets that have received more applications than the average applications.
SELECT PetID, ApplicationsReceived
FROM pet_adoption_related_dataset
WHERE ApplicationsReceived > (
    SELECT AVG(ApplicationsReceived)
    FROM pet_adoption_related_dataset
);

#Q12. Find the adoption status of pets along with their breed.
SELECT p.PetID, p.Breed, r.AdoptionStatus
FROM pet_adoption_data p
INNER JOIN pet_adoption_related_dataset r
ON p.PetID = r.PetID;

