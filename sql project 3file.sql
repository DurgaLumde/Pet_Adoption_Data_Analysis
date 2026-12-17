use pet_adoptions;

#Advanced Level

#Q13. Rank shelters based on total applications received.
SELECT ShelterName, SUM(ApplicationsReceived) AS total_applications,
RANK() OVER (ORDER BY SUM(ApplicationsReceived) DESC) AS ranking
FROM pet_adoption_related_dataset
GROUP BY ShelterName;

#Q14. Find the average medical cost for each shelter using PARTITION BY.
SELECT PetID, ShelterName, MedicalCost,
AVG(MedicalCost) OVER (PARTITION BY ShelterName) AS avg_cost
FROM pet_adoption_related_dataset;

#Q15. Find the highest grooming cost in each shelter city.
SELECT ShelterCity, MAX(GroomingCost) AS highest_cost
FROM pet_adoption_related_dataset
GROUP BY ShelterCity;

#Q16. Find pets that require follow-up and display their pet type.
SELECT p.PetID, p.PetType, r.ShelterName, r.FollowUpRequired
FROM pet_adoption_data p
JOIN pet_adoption_related_dataset r
ON p.PetID = r.PetID
WHERE r.FollowUpRequired = 1;

#Q17. Calculate the total medical and grooming cost for each pet.
SELECT PetID, MedicalCost, GroomingCost,
(MedicalCost + GroomingCost) AS total_cost
FROM pet_adoption_related_dataset;

#Q18. Find the average adoption fee for each pet type using PARTITION BY.
SELECT PetID, PetType, AdoptionFee,
AVG(AdoptionFee) OVER (PARTITION BY PetType) AS avg_fee
FROM pet_adoption_data;

#Q19. Find pets whose adoption fee is higher than the average fee of their pet type.
SELECT PetID, PetType, AdoptionFee
FROM (
    SELECT PetID, PetType, AdoptionFee,
    AVG(AdoptionFee) OVER (PARTITION BY PetType) AS avg_fee
    FROM pet_adoption_data
) AS pet
WHERE AdoptionFee > avg_fee;


