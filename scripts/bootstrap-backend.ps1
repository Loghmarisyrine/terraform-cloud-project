param(
  [Parameter(Mandatory = $true)][string]$Bucket,
  [string]$Region = "us-east-1"
)

# Création (sans erreur bloquante si le bucket existe déjà)
aws s3api create-bucket --bucket $Bucket --region $Region

# Versioning
aws s3api put-bucket-versioning --bucket $Bucket `
  --versioning-configuration Status=Enabled

# Chiffrement
aws s3api put-bucket-encryption --bucket $Bucket `
  --server-side-encryption-configuration 'Rules=[{ApplyServerSideEncryptionByDefault={SSEAlgorithm=AES256}}]'

# Blocage de l'accès public
aws s3api put-public-access-block --bucket $Bucket `
  --public-access-block-configuration BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

# Tags
aws s3api put-bucket-tagging --bucket $Bucket `
  --tagging 'TagSet=[{Key=Project,Value=cloud5},{Key=ManagedBy,Value=bootstrap-script}]'

Write-Host "Backend prêt : $Bucket"