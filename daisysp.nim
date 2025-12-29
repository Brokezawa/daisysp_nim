## DaisySP - Complete Nim wrapper for DaisySP Library
## 
## This module provides Nim bindings to the complete DaisySP library.
## It includes both LGPL and MIT licensed modules.
##
## For license-specific imports:
## - Use `import daisysp_lgpl` for LGPL-only modules
## - Use `import daisysp_mit` for MIT-only modules
## - Use `import daisysp` (this module) for all modules
##
## License: Mixed (LGPL-2.1 for LGPL modules, MIT for MIT modules)

# Re-export all modules from both licenses
import daisysp_lgpl
export daisysp_lgpl

import daisysp_mit
export daisysp_mit
