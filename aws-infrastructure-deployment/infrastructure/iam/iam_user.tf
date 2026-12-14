/*This is a data block that fetches an existing user named "Fakunlek"
data "aws_iam_user" "example" {
    user_name = "FakunleK"
}

 This is a resource block that creates an iam user name "Fakunlek"
resource "aws_iam_user" "example" {
  name = "Fakunlek"
  }*/


# This module create Iam users
resource "aws_iam_user" "Test-user1" {
  name = "Fakunlek"
}

resource "aws_iam_user" "Test-user2" {
  name = "Smithj"
}

resource "aws_iam_user" "Test-user3" {
  name = "kayfako"
}

resource "aws_iam_user" "Test-user4" {
  name = "Rotimi"
}

# This module create a group
resource "aws_iam_group" "security-architect" {
  name = "security-architect"
}

#This module add users above to the group
resource "aws_iam_group_membership" "team" {
  name = "terraform-group-membership"

  users = [
    aws_iam_user.Test-user1.name,
    aws_iam_user.Test-user2.name,
    aws_iam_user.Test-user3.name,
    aws_iam_user.Test-user4.name
  ]

  group = aws_iam_group.security-architect.name
}


