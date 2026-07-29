package com.mirceanton.firefly_flutter

import io.flutter.embedding.android.FlutterFragmentActivity

// local_auth's Android biometric prompt (androidx.biometric.BiometricPrompt)
// requires a FragmentActivity host — plain FlutterActivity doesn't satisfy
// that, so authenticate() would throw at runtime without this.
class MainActivity : FlutterFragmentActivity()
