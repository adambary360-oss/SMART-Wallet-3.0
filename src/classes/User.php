<?php

class user {

private $id;
private $nom;
private $email;
private $Password;

public function __construct($id,$nom,$email,$Password)
{
$this->id = $id;
$this->setNom($nom);
$this->setEmail($email);
$this->setPassword($Password);
}


public function getPassword() : string
{
    return $this->Password;
}
public function getemail() : string
{
    return $this->email;
}
public function getnom() : string
{
    return $this->nom;
}
public function getid() : int
{
    return $this->id;
}

public function setNom($nom) : void
{
$nom = trim($nom);

if ($nom === '') {
    throw new InvalidArgumentException("mon est invalide");
    
}

}
public function setEmail($email) : void
{
    if (!filter_var($email,FILTER_VALIDATE_EMAIL)) {
    throw new InvalidArgumentException("email est invalide");
    }
    $this->email = $email ;
}

public function setPasswordHash($Password) : void
{
    if (strlen($Password) < 8) {
    throw new InvalidArgumentException("password est invalide");
    }
    $this->Password = password_hash($Password,PASSWORD_ARGON2ID);
}


}