FROM rocker/tidyverse:4.2.1

MAINTAINER Lukas Novak <lukasjirinovak@gmail.com>

# Install system dependencies
# cmake is required for nloptr (dependency of many stats packages)
RUN apt-get update && apt-get install -y \
    cmake \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install R packages
# 1. Downgrade MatrixModels to 0.5-1 to avoid R 4.4.0 requirement
RUN R -e "install.packages('remotes')" \
    && R -e "remotes::install_version('MatrixModels', version = '0.5-1', repos = 'http://cran.us.r-project.org')"

# 2. Install CRAN packages
# We install all packages listed in the Rmd setup chunk + dependencies we found missing (MissMech, mokken, Bayesrel)
# We also explicitly install dplyr and officer to ensure we have recent versions
RUN R -e "install.packages(c( \
    'psych', 'janitor', 'Routliers', 'car', 'ufs', 'GPArotation', 'gt', \
    'markdown', 'broom', 'rstatix', 'insight', 'flextable', 'mirt', \
    'latticeExtra', 'lavaan', 'corx', 'officer', 'equaltestMI', 'semTools', \
    'officedown', 'MissMech', 'mokken', 'Bayesrel', 'papaja', 'dplyr', 'stargazer', 'texreg' \
    ), repos = 'http://cran.us.r-project.org')"

# 3. Install GitHub packages
RUN R -e "remotes::install_github('melissagwolf/dynamic')" \
    && R -e "remotes::install_github('Lukas-Novak/psychtoolbox')"

# Copy project files
COPY . /home/rstudio
RUN chown -R rstudio:rstudio /home/rstudio
WORKDIR /home/rstudio
