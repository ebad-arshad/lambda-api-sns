module "iam" {
  source       = "./modules/iam"
  nasa_updates = module.sns.nasa_updates
}

module "sns" {
  source = "./modules/sns"
  email  = var.email
}

module "lambda" {
  source         = "./modules/lambda"
  api_key        = var.api_key
  iam_for_lambda = module.iam.iam_for_lambda
  nasa_updates   = module.sns.nasa_updates
}

module "eventbridge" {
  source   = "./modules/eventbridge"
  nasa_api = module.lambda.nasa_api
}
