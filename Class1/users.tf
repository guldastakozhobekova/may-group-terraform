





resource "aws_iam_user" "loopusers" {
    for_each = toset(["tim", "ann", "brad"])

    name = each.value

}
