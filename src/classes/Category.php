<?php

class Category{

private $id;
private $nom;
private $userId;
private $discription;

public  function __construct($id,$nom,$userId,$Description)
{
$this->id = $id;
$this->setnom($nom);
$this->userId = $userId;

}


public function getId() : int
{
    return $this->id;
}
public function getnom() : string
{
    return $this->nom;
}
public function getUserId() : int
{
    return $this->userId;
}


public function setnom($nom) : void
  {
$nom = trim($nom);
if ($nom === "") {
throw new InvalidArgumentException("Le nom ne peut pas être vide.");
}
$this->nom = $nom;

}
}
