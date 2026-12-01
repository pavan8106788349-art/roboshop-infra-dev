<<<<<<< HEAD
locals {
    my_ip = "${chomp(data.http.my_public_ip_v4.response_body)}/32"
    bastion_sg_id = data.aws_ssm_parameter.bastion.sg_id.value
    mongodb_sg_id = data.aws_ssm_parameter.mongodb_sg_id.value
    catalogue_sg_id = data.aws_ssm_parameter.catalogue_sg_id.value
    user_sg_id = data.aws_ssm_parameter.user_sg_id.value
}
=======

>>>>>>> 5f062a326f7bbe5ff81bee8fbefa989d5989b2a6
