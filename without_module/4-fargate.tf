resource "aws_iam_role" "fargate-pod-execution-role" {
    name = "fargate-pod-execution-role"
    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Action = "sts:AssumeRole"
                Effect = "Allow"
                Principal = {
                    Service = "eks-fargate-pods.amazonaws.com"
                }
            }
        ]
    })
}

resource "aws_iam_role_policy_attachment" "fargate-pod-execution-role-attachment" {
    role = aws_iam_role.fargate-pod-execution-role.name
    policy_arn = "arn:aws:iam::aws:policy/AmazonEKSFargatePodExecutionRolePolicy"
}

resource "aws_eks_fargate_profile" "demo-eks-fg-profile" {
    fargate_profile_name = "demo-eks-fg-profile"
    cluster_name         = aws_eks_cluster.demo-eks-cluster.name
    pod_execution_role_arn = aws_iam_role.fargate-pod-execution-role.arn
    selector {
        namespace = "kube-system"
        # can further filter by labels
    }
    selector  {
      namespace = "default"
    }
    subnet_ids = [
        aws_subnet.private-subnet-1.id,
        aws_subnet.private-subnet-2.id
    ]
    depends_on = [aws_iam_role_policy_attachment.fargate-pod-execution-role-attachment]
}