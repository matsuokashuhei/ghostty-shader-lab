// =============================================================================
// Cosmic Nebula — Analog VHS, Prism Shards & Spinning 3D Emblem — Ghostty Shader
// Golden-amber cosmic nebula, multi-layer 3D starfield, volumetric prism shafts,
// 3D spinning emblem with customizable macOS fonts, and analog VHS tape aesthetics.
// =============================================================================
//
// Customization knobs:
//   CN_BRIGHTNESS    : Overall brightness multiplier (0.92 = balanced cosmic contrast)
//   CN_DIM_TEXT      : Subtle highlight compression for terminal text legibility (0.0 .. 0.4)
//   CN_SHOW_LOGO     : 1 = spinning 3D emblem, 0 = nebula + prism rays only
//   CN_SPIN_SPEED    : Rotation speed multiplier (1.0 = ~5.0s half-turn, smooth 5s half-turn cycle)
//   CN_VHS_STRENGTH  : Analog VHS low-pass softness, YIQ chroma bleed, glitches & grain (0.0 .. 1.0)
//   CN_INTRO_GLITCH  : 1 = 3.4s VHS power-on, vertical roll & monochrome-to-color lock-in, 0 = skip
//   CN_TOP_FADE      : Smooth top-edge fade into iBackgroundColor to blend with titlebar (0.0 .. 0.3)
//   CN_TEXT_*        : Emblem text & font (any macOS font or .ttf/.otf file, or "builtin").
//                      Update easily via:
//                        ./scripts/set-cosmic-nebula-text.sh "YATTEIKI" --font "Futura-Bold"
//                        ./scripts/set-cosmic-nebula-text.sh --list-fonts
// =============================================================================

#define CN_BRIGHTNESS    0.92
#define CN_DIM_TEXT      0.16
#define CN_SHOW_LOGO     1
#define CN_SPIN_SPEED    1.0
#define CN_VHS_STRENGTH  1.0
#define CN_INTRO_GLITCH  1
#define CN_TOP_FADE      0.12

// BEGIN CN_TEXT_CONFIG (auto-managed by scripts/set-cosmic-nebula-text.sh)
// Current text: "YATTEIKI" | font: "Futura-Bold"
#define CN_USE_BAKED_SDF 1
#define CN_SDF_W         160
#define CN_SDF_H         40
#define CN_SDF_HALF_X    0.36800
#define CN_SDF_HALF_Y    0.09200
#define CN_SDF_RANGE     0.02760
#define CN_FRAME_HALF_X  0.38860
const uint CN_SDF_DATA[1600] = uint[1600](
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFDFFFFFFu, 0xF4F4F5F7u, 0xF4F4F4F4u, 0xFFFFFBF6u, 0xF4F4F5F9u, 0xF4F4F4F4u, 0xFFFBF6F4u,
    0xFFFFFFFFu, 0xF6FBFFFFu, 0xF4F4F4F4u, 0xF6F4F4F4u, 0xF4F6FBFBu, 0xF4F4F4F4u, 0xFDF7F5F4u, 0xFFFFFFFFu, 0xF6FBFFFFu, 0xF4F4F4F4u,
    0xF7F5F4F4u, 0xFFFFFFFDu, 0xF4F5F7FDu, 0xF4F4F4F4u, 0xF4F4F4F4u, 0xF4F4F4F4u, 0xF7FCF9F5u, 0xF4F4F4F5u, 0xF6F4F4F4u, 0xF5F7FDFBu,
    0xF4F4F4F4u, 0xFBF6F4F4u, 0xFFFFFFFFu, 0xF4F4F5F8u, 0xF4F4F4F4u, 0xF8F6F4F4u, 0xF4F4F4F5u, 0xF5F4F4F4u, 0xFFFFFFF9u, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xE9F4FFFFu, 0xDFDFDFE2u, 0xDFDFDFDFu, 0xEEF1E7E1u, 0xDFDFE0E5u, 0xDFDFDFDFu, 0xF1E7E1DFu,
    0xFFFFFFFDu, 0xE1E7F1FDu, 0xDFDFDFDFu, 0xE1DFDFDFu, 0xDFE1E7E7u, 0xDFDFDFDFu, 0xE9E2DFDFu, 0xFFFFFFF4u, 0xE1E7F1FDu, 0xDFDFDFDFu,
    0xE2DFDFDFu, 0xF4FDF4E9u, 0xDFDFE2E9u, 0xDFDFDFDFu, 0xDFDFDFDFu, 0xDFDFDFDFu, 0xE2E9E5E0u, 0xDFDFDFDFu, 0xE1DFDFDFu, 0xDFE2E9E7u,
    0xDFDFDFDFu, 0xE7E1DFDFu, 0xEBF7FCF1u, 0xDFDFE0E4u, 0xDFDFDFDFu, 0xE3E1DFDFu, 0xDFDFDFE0u, 0xE0DFDFDFu, 0xFFFAEEE5u, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xD6E3F2FFu, 0xCACACACEu, 0xCACACACAu, 0xDCDFD4CCu, 0xCACACBD1u, 0xCACACACAu, 0xDFD4CCCAu,
    0xFEFFFEEEu, 0xCCD4DFEEu, 0xCACACACAu, 0xCCCACACAu, 0xCACCD4D4u, 0xCACACACAu, 0xD6CECACAu, 0xFEFFF2E3u, 0xCCD4DFEEu, 0xCACACACAu,
    0xCECACACAu, 0xE3EEE3D6u, 0xCACACED6u, 0xCACACACAu, 0xCACACACAu, 0xCACACACAu, 0xCED6D1CBu, 0xCACACACAu, 0xCCCACACAu, 0xCACED6D4u,
    0xCACACACAu, 0xD4CCCACAu, 0xD9E6EDDFu, 0xCACACBCFu, 0xCACACACAu, 0xCFCCCACAu, 0xCACACACBu, 0xCBCACACAu, 0xFAEADCD1u, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xC5D4E5F7u, 0xB5B5B5BAu, 0xB5B5B5B5u, 0xCCD0C2B8u, 0xB5B5B6BFu, 0xB5B5B5B5u, 0xD0C2B8B5u,
    0xF3FFF3E0u, 0xB8C2D0E0u, 0xB5B5B5B5u, 0xB8B5B5B5u, 0xB5B8C2C2u, 0xB5B5B5B5u, 0xC5BAB5B5u, 0xF3F7E5D4u, 0xB8C2D0E0u, 0xB5B5B5B5u,
    0xBAB5B5B5u, 0xD4E0D4C5u, 0xB5B5BAC5u, 0xB5B5B5B5u, 0xB5B5B5B5u, 0xB5B5B5B5u, 0xBAC4BFB6u, 0xB5B5B5B5u, 0xB8B5B5B5u, 0xB5BAC5C2u,
    0xB5B5B5B5u, 0xC2B8B5B5u, 0xC8D7DFD0u, 0xB5B5B6BCu, 0xB5B5B5B5u, 0xBBB8B5B5u, 0xB5B5B5B6u, 0xB6B5B5B5u, 0xEEDCCCBFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xB6C8DBEFu, 0x9F9FA0A7u, 0x9F9F9F9Fu, 0xBFC3B2A5u, 0x9F9FA2AEu, 0x9F9F9F9Fu, 0xC3B2A59Fu,
    0xE9F7EAD6u, 0xA5B2C3D6u, 0x9F9F9F9Fu, 0xA59F9F9Fu, 0x9FA5B2B2u, 0x9F9F9F9Fu, 0xB6A7A09Fu, 0xEAEFDBC8u, 0xA5B2C3D6u, 0x9F9F9F9Fu,
    0xA7A09F9Fu, 0xC8D6C8B6u, 0x9FA0A7B6u, 0x9F9F9F9Fu, 0x9F9F9F9Fu, 0x9F9F9F9Fu, 0xA7B5AEA2u, 0x9F9F9FA0u, 0xA59F9F9Fu, 0xA0A7B6B2u,
    0x9F9F9F9Fu, 0xB2A59F9Fu, 0xB9C8D3C3u, 0x9F9FA1AAu, 0x9F9F9F9Fu, 0xAAA59F9Fu, 0x9F9F9FA1u, 0xA29F9F9Fu, 0xE5D1BFAEu, 0xFFFFFFF9u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xACC1D6EBu, 0x8A8A8B99u, 0x8A8A8A8Au, 0xB6BCA794u, 0x8A8A91A2u, 0x8A8A8A8Au, 0xBBA7948Au,
    0xE0E4E1CFu, 0x94A7BACEu, 0x8A8A8A8Au, 0x948A8A8Au, 0x8A94A7A7u, 0x8A8A8A8Au, 0xAC998B8Au, 0xE5EBD6C1u, 0x94A7BCD0u, 0x8A8A8A8Au,
    0x998B8A8Au, 0xC1D0C1ACu, 0x8A8B99ACu, 0x8A8A8A8Au, 0x8A8A8A8Au, 0x8A8A8A8Au, 0x99ABA291u, 0x8A8A8A8Bu, 0x948A8A8Au, 0x8B99ACA7u,
    0x8A8A8A8Au, 0xA7948A8Au, 0xAABCC9BCu, 0x8A8A8D9Bu, 0x8A8A8A8Au, 0x9C948A8Au, 0x8A8A8A8Du, 0x918A8A8Au, 0xE0CBB6A2u, 0xFFFFFFF5u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x75758095u, 0x7C757575u, 0xB5BAA58Fu, 0x757B8BA0u, 0x75757575u, 0xB4A18D7Bu,
    0xCFCFCFC8u, 0x8B9FB3C7u, 0x7575757Au, 0x907D7575u, 0x7C8FA5A5u, 0x75757575u, 0xAA958075u, 0xE4EAD5BFu, 0x8FA5BACFu, 0x7575757Cu,
    0x95807575u, 0xBFCFBFAAu, 0x758095AAu, 0x75757575u, 0x75757575u, 0x78757575u, 0x95A99F8Au, 0x75757580u, 0x8F7C7575u, 0x8095AAA5u,
    0x75757575u, 0xA58F7C75u, 0x9EAEBEBAu, 0x75757E8Du, 0x75757575u, 0x99928278u, 0x75757685u, 0x8A787575u, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x606B8095u, 0x7A666060u, 0xBABAA58Fu, 0x6E8093A7u, 0x63606062u, 0xAE9A8674u,
    0xBABABABAu, 0x8598ACB9u, 0x60606272u, 0x95827062u, 0x7A8FA5A9u, 0x60606066u, 0xAA95806Bu, 0xE4EAD5BFu, 0x8FA5BACFu, 0x6060667Au,
    0x95806B60u, 0xBFCFBFAAu, 0x6B8095AAu, 0x60606060u, 0x60606060u, 0x75636060u, 0x95A99F8Au, 0x60606B80u, 0x8F7A6660u, 0x8095AAA5u,
    0x6060606Bu, 0xA58F7A66u, 0x90A1B2B9u, 0x60627281u, 0x6F646060u, 0x9A9E8D7Eu, 0x60617085u, 0x8A756360u, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x556A8095u, 0x7A65514Bu, 0xC1BAA58Fu, 0x75889BAEu, 0x5A4C5062u, 0xA393806Du,
    0xA5A5A5A5u, 0x7F92A2A5u, 0x534B586Cu, 0x9D8A7764u, 0x7A8FA5AFu, 0x554B5165u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4B51657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x4B4A4B55u, 0x4D4D4D4Du, 0x75604F4Du, 0x95A99F8Au, 0x4B556A80u, 0x8F7A6551u, 0x8095AAA5u,
    0x514B556Au, 0xA58F7A65u, 0x8594A6B3u, 0x4B556475u, 0x7B6B5D50u, 0x9AA89B8Cu, 0x4C5A7085u, 0x8A75604Eu, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x556A8095u, 0x7A655042u, 0xC7BAA58Fu, 0x7C8EA2B6u, 0x53465669u, 0x8F8B7A67u,
    0x8F8F8F8Fu, 0x798A8F8Fu, 0x58465165u, 0xA4917F6Cu, 0x7A8FA5B4u, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x50424055u, 0x5A5A5A59u, 0x75615A5Au, 0x95A99F8Au, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0xA58F7A65u, 0x798898A9u, 0x49475868u, 0x897A6959u, 0x9AAEA998u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x556A8095u, 0x7A655042u, 0xCBBAA58Fu, 0x8396A9BDu, 0x4C495D71u, 0x7A7A7260u,
    0x7A7A7A7Au, 0x6F7A7A7Au, 0x604C4A5Du, 0xAC988572u, 0x7A8FA5B8u, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x5F4C4255u, 0x7070706Du, 0x76707070u, 0x95A99F8Au, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0xA38F7A65u, 0x6B7B8C9Cu, 0x55474B5Cu, 0x96857666u, 0x9AAFB5A6u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x556A8095u, 0x7A655042u, 0xCEBAA58Fu, 0x8A9DB1C5u, 0x45516477u, 0x65656255u,
    0x65656565u, 0x5F656565u, 0x67534551u, 0xB39F8D7Au, 0x7A8FA5B9u, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x65504255u, 0x8585847Au, 0x85858585u, 0x95A9A18Du, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x9D8F7A65u, 0x5F6F8090u, 0x6453464Eu, 0xA3938273u, 0x9AAFBFB3u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x556A8095u, 0x7A655042u, 0xCFBAA58Fu, 0x91A4B8CCu, 0x45586C7Fu, 0x54514E45u,
    0x55555555u, 0x4C515455u, 0x6E5B4742u, 0xBBA79380u, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x65504255u, 0x9A9A8F7Au, 0x9A9A9A9Au, 0x95AAAA9Du, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x938F7A65u, 0x52637382u, 0x70605146u, 0xB09F9081u, 0x9AAFC4C0u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x556A8095u, 0x7A655042u, 0xCFBAA58Fu, 0x98ACC0D3u, 0x4C607285u, 0x6358483Cu,
    0x65656565u, 0x45556265u, 0x75624F3Du, 0xC1AE9B88u, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x65504255u, 0xA3A18F7Au, 0xA4A3A3A3u, 0x95AAB5A9u, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x868E7A65u, 0x47556677u, 0x7E6F5E4Du, 0xBDAE9D8Cu, 0x9AAFC5CDu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xAABFD5EAu, 0x556A8095u, 0x7A655042u, 0xCFBAA58Fu, 0x9FB3C7DAu, 0x54677A8Du, 0x75634F43u,
    0x7A7A7A7Au, 0x4E62737Au, 0x7D6A5644u, 0xC7B6A28Fu, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x65504255u, 0x8F8F8C7Au, 0x908F8F8Fu, 0x95AAAC9Bu, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x7A877A65u, 0x4A4A596Bu, 0x8A7A6B5Bu, 0xCBBAAA9Bu, 0x9AAFC5D6u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFDFFFFFFu, 0xAABFD5E9u, 0x556A8095u, 0x7A655042u, 0xCFBAA58Fu, 0xA7BBCFDEu, 0x5B6F8294u, 0x78644F48u,
    0x8F8F8F89u, 0x4F637787u, 0x83715D4Au, 0xCBBEAA97u, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x634F4255u, 0x7A7A7A75u, 0x7F7A7A7Au, 0x95AAA590u, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x6E7E7A65u, 0x59494D5Du, 0x97887768u, 0xD8C8B8A7u, 0x9AAFC5DAu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xF2FFFFFFu, 0xA9BCCFE0u, 0x556A8095u, 0x7A655042u, 0xCBB9A48Fu, 0xAFC3D6DCu, 0x6275889Cu, 0x725E4B4Fu,
    0x95A19885u, 0x495B6F82u, 0x8A796551u, 0xCEC5B19Du, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x58484155u, 0x65656563u, 0x7A686565u, 0x95AAA58Fu, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x4E42556Au, 0x606F7262u, 0x65554850u, 0xA4948576u, 0xE5D6C5B5u, 0x9AAFC5DAu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xE6F7FFFFu, 0xA0B1C3D5u, 0x556A7E90u, 0x7A655042u, 0xBFAE9D8Cu, 0xB6CADBD0u, 0x6A7D8FA2u, 0x6C584856u,
    0x8E9E917Fu, 0x4855687Cu, 0x927F6C58u, 0xCFCDB9A5u, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x483B4055u, 0x5050504Fu, 0x7A655350u, 0x95AAA58Fu, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x4540556Au, 0x515D5E55u, 0x73635145u, 0xB2A29181u, 0xECE3D3C2u, 0x9AAFC5DAu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xD9EBFCFFu, 0x94A6B7C8u, 0x51637384u, 0x705F4C3Fu, 0xB3A19081u, 0xBED1D5C5u, 0x718397AAu, 0x64514B5Du,
    0x88978A77u, 0x4D4E6275u, 0x99867460u, 0xCFD4C0ACu, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xE4EAD5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x4C3E4055u, 0x55555554u, 0x7A655655u, 0x95AAA58Fu, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x4240556Au, 0x4D585950u, 0x7D6A5544u, 0xBDAD9C8Cu, 0xEFEDDDCDu, 0x9AAFC5DAu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xCDDFF0FFu, 0x899AAABCu, 0x46566879u, 0x64534237u, 0xA7968575u, 0xC5D5C9B8u, 0x798A9DB1u, 0x5D4A5265u,
    0x82918371u, 0x55495B6Fu, 0xA18D7B68u, 0xCFDAC8B4u, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xE3E7D5BFu, 0x8FA5BACFu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x5C4A4155u, 0x6A6A6A68u, 0x7A6C6A6Au, 0x95AAA58Fu, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x4C42556Au, 0x5C6B6D5Fu, 0x7363514Bu, 0xB3A39484u, 0xEDE4D3C4u, 0x9AAFC5DAu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xC2D3E4F5u, 0x7E8D9EB0u, 0x3F4B5C6Eu, 0x58473F3Fu, 0x9B8A7A69u, 0xCCCEBDACu, 0x8092A5B9u, 0x56495A6Du,
    0x7B8A7D6Au, 0x5B4A5568u, 0xA995826Fu, 0xCED4CEBCu, 0x7A8FA5BAu, 0x55425065u, 0xAA95806Au, 0xD5D5D1BFu, 0x8FA5BACEu, 0x4250657Au,
    0x95806A55u, 0xBFCFBFAAu, 0x6A8095AAu, 0x644F4255u, 0x80808078u, 0x81808080u, 0x95AAA590u, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x68797A65u, 0x67564C59u, 0xA6968576u, 0xE5D7C6B5u, 0x9AAFC5DAu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xFBFFFFFFu, 0xB5C6D8E9u, 0x728293A4u, 0x4F465061u, 0x4C475155u, 0x8F7E6F5Eu, 0xCFC2B1A0u, 0x869AADC1u, 0x504D6074u,
    0x74837763u, 0x63504D60u, 0xAF9C8877u, 0xBFBFC2C2u, 0x7A8FA5B9u, 0x55425065u, 0xAA95806Au, 0xBFC0BFBCu, 0x8FA5B9BFu, 0x4250657Au,
    0x95806A55u, 0xBCBFBCAAu, 0x6A8095AAu, 0x65504255u, 0x95958E7Au, 0x95959595u, 0x95AAAC9Cu, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x76847A65u, 0x594C5565u, 0x98897A69u, 0xD9C8B9A9u, 0x9AAFC5DAu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xEEFFFFFFu, 0xA9BACCDDu, 0x66778898u, 0x60514755u, 0x48556369u, 0x84736251u, 0xC7B6A494u, 0x8DA1B4C8u, 0x4B55687Bu,
    0x6D7B705Du, 0x6A56495Au, 0xB7A4907Du, 0xAAAAAEB9u, 0x7A8FA3AAu, 0x55425065u, 0xA795806Au, 0xAAAAAAAAu, 0x8FA3AAAAu, 0x4250657Au,
    0x95806A55u, 0xAAAAAAA7u, 0x6A8095A8u, 0x65504255u, 0xA5A28F7Au, 0xA5A5A5A5u, 0x95AAB3A8u, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x818C7A65u, 0x4D506172u, 0x8C7B6B5Cu, 0xCCBCAA9Bu, 0x9AAFC5D6u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xE2F4FFFFu, 0x9DAFC0D0u, 0x5B6B7B8Cu, 0x6F5E4C4Au, 0x5062737Cu, 0x77675647u, 0xBCAA9988u, 0x95A9BCC9u, 0x4A5B6F82u,
    0x60696353u, 0x725E4C50u, 0xBAAA9784u, 0x95959CACu, 0x7A8E9595u, 0x55425065u, 0x9591806Au, 0x95959595u, 0x8E959595u, 0x4250657Au,
    0x91806A55u, 0x95959595u, 0x6A80959Eu, 0x65504255u, 0x95958E7Au, 0x95959595u, 0x95AAA799u, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x8D8F7A65u, 0x4E5D6E7Eu, 0x7E6F5F4Eu, 0xBDAE9E8Du, 0x9AAFC5CDu, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xD6E7F8FFu, 0x91A2B3C5u, 0x4E5F7081u, 0x7A695848u, 0x5C6E7E88u, 0x6C5B4A4Bu, 0xAF9E8D7Du, 0x9CAFC3C0u, 0x50637788u,
    0x4F555147u, 0x79665345u, 0xB9B29F8Bu, 0x808190A5u, 0x78808080u, 0x55424F64u, 0x80807C6Au, 0x81828080u, 0x80808080u, 0x424F6478u,
    0x807C6A55u, 0x82808080u, 0x6A809592u, 0x644F4255u, 0x80808078u, 0x80808080u, 0x95A9A08Bu, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0x998F7A65u, 0x596B7A89u, 0x7261514Bu, 0xB09F9081u, 0x9AAFC4C0u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xC9DBECFEu, 0x8596A7B8u, 0x46536576u, 0x85756352u, 0x68798994u, 0x614F4756u, 0xA3918172u, 0xA4B7C3B4u, 0x586B7D90u,
    0x3D3F3D44u, 0x806D5A46u, 0xBABAA793u, 0x6C7A8FA5u, 0x686A6A6Au, 0x4F3E4A5Cu, 0x6A6A6A60u, 0x7A7A6C6Au, 0x6A6A6A6Cu, 0x3E4A5C68u,
    0x6A6A604Fu, 0x7A6C6A6Au, 0x6A80958Fu, 0x5C4A4155u, 0x6A6A6A68u, 0x756B6A6Au, 0x95A99F8Au, 0x42556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5042556Au, 0xA18F7A65u, 0x66778697u, 0x64554955u, 0xA3938273u, 0x9AAFBFB2u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFFFFFFFFu, 0xBDCFE0F3u, 0x7A8A9BACu, 0x4C485969u, 0x90806F5Eu, 0x7384949Fu, 0x55465062u, 0x97867665u, 0xABBEB9A9u, 0x5E728598u,
    0x3D3A3C4Bu, 0x8675624Eu, 0xBAC1AE9Au, 0x657A8FA5u, 0x54555556u, 0x443C414Cu, 0x5555554Fu, 0x7A7A6556u, 0x55555665u, 0x3C414C54u,
    0x55554F44u, 0x7A655655u, 0x6A80958Fu, 0x4C414155u, 0x55555554u, 0x75605555u, 0x95A99F8Au, 0x43556A80u, 0x8F7A6550u, 0x8095AAA5u,
    0x5043556Au, 0xA48F7A65u, 0x738293A3u, 0x55495162u, 0x94857666u, 0x9AAFB5A6u, 0x455A7085u, 0x8A75604Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xFDFFFFFFu, 0xB1C3D6E9u, 0x6F7E8FA0u, 0x5850535Eu, 0x9C8A7A69u, 0x7E8FA0ABu, 0x51515D6Eu, 0x8C7B6B5Au, 0xB3BDAD9Cu, 0x66798B9Fu,
    0x50505054u, 0x8E7C6856u, 0xBAC6B5A2u, 0x657A8FA5u, 0x50505053u, 0x50505050u, 0x50505050u, 0x7A7A6553u, 0x50505365u, 0x50505050u,
    0x50505050u, 0x7A655350u, 0x6A80958Fu, 0x50505056u, 0x50505050u, 0x75605150u, 0x95A99F8Au, 0x50566A80u, 0x8F7A6553u, 0x8095AAA5u,
    0x5350566Au, 0xA58F7A65u, 0x7E8F9FAFu, 0x51515E6Fu, 0x8879685Au, 0x9AAEA797u, 0x505B7085u, 0x8A756051u, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xF7FFFFFFu, 0xA7BACEE2u, 0x68748494u, 0x67656565u, 0xA7968575u, 0x899AACB7u, 0x65656A7Au, 0x80706765u, 0xB9B5A290u, 0x6E8093A7u,
    0x65656565u, 0x95827065u, 0xBACBBDA9u, 0x687A8FA5u, 0x65656565u, 0x65656565u, 0x65656565u, 0x7A7A6865u, 0x65656568u, 0x65656565u,
    0x65656565u, 0x7A686565u, 0x6C80958Fu, 0x65656565u, 0x65656565u, 0x75666565u, 0x95A99F8Au, 0x65656C80u, 0x8F7A6865u, 0x8095AAA5u,
    0x6565656Cu, 0xA58F7A68u, 0x8A9BACB6u, 0x65656C7Au, 0x7A6D6665u, 0x9AA89B8Au, 0x65657085u, 0x8A756665u, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xF5FFFFFFu, 0xA0B5CADFu, 0x7A7A7E8Cu, 0x7A7A7A7Au, 0xB3A19081u, 0x96A6B7C2u, 0x7A7A7B85u, 0x7C7A7A7Au, 0xBEB09B87u, 0x7B879AAEu,
    0x7A7A7A7Au, 0x9D8A7C7Au, 0xBACDC4B0u, 0x7A7E90A5u, 0x7A7A7A7Au, 0x7A7A7A7Au, 0x7A7A7A7Au, 0x7E7E7A7Au, 0x7A7A7A7Au, 0x7A7A7A7Au,
    0x7A7A7A7Au, 0x7E7A7A7Au, 0x7A819590u, 0x7A7A7A7Au, 0x7A7A7A7Au, 0x7C7A7A7Au, 0x95A99F8Au, 0x7A7A7A81u, 0x907E7A7Au, 0x8195AAA5u,
    0x7A7A7A7Au, 0xA5907E7Au, 0x97A7B8BAu, 0x7A7A7B88u, 0x7B7A7A7Au, 0x9AA49181u, 0x7A7A7B85u, 0x8A7C7A7Au, 0xDFCAB59Fu, 0xFFFFFFF4u,
    0xF6FFFFFFu, 0xA5B8CCE1u, 0x8F8F8F94u, 0x8F8F8F8Fu, 0xBFAE9F92u, 0xA3B3C4CEu, 0x8F8F8F94u, 0x8F8F8F8Fu, 0xC3B3A092u, 0x8F94A3B5u,
    0x8F8F8F8Fu, 0xA5948F8Fu, 0xBDD1CCB8u, 0x8F9098A9u, 0x8F8F8F8Fu, 0x8F8F8F8Fu, 0x8F8F8F8Fu, 0x90908F8Fu, 0x8F8F8F8Fu, 0x8F8F8F8Fu,
    0x8F8F8F8Fu, 0x908F8F8Fu, 0x8F909C98u, 0x8F8F8F8Fu, 0x8F8F8F8Fu, 0x8F8F8F8Fu, 0x9CADA594u, 0x8F8F8F90u, 0x98908F8Fu, 0x909CAEA9u,
    0x8F8F8F8Fu, 0xA998908Fu, 0xA4B5C4BDu, 0x8F8F8F94u, 0x8F8F8F8Fu, 0xA0A89890u, 0x8F8F8F92u, 0x948F8F8Fu, 0xE1CCB8A5u, 0xFFFFFFF6u,
    0xFBFFFFFFu, 0xB2C2D4E7u, 0xA5A5A5A7u, 0xA5A5A5A5u, 0xCCBDAFA6u, 0xB2C1D0DAu, 0xA5A5A5A7u, 0xA5A5A5A5u, 0xCCBDAFA6u, 0xA5A7B2C1u,
    0xA5A5A5A5u, 0xB2A7A5A5u, 0xC6D9D4C2u, 0xA5A5A9B6u, 0xA5A5A5A5u, 0xA5A5A5A5u, 0xA5A5A5A5u, 0xA5A5A5A5u, 0xA5A5A5A5u, 0xA5A5A5A5u,
    0xA5A5A5A5u, 0xA5A5A5A5u, 0xA5A5ACA9u, 0xA5A5A5A5u, 0xA5A5A5A5u, 0xA5A5A5A5u, 0xACB8B2A7u, 0xA5A5A5A5u, 0xA9A5A5A5u, 0xA5ACB9B6u,
    0xA5A5A5A5u, 0xB6A9A5A5u, 0xB2C2D1C6u, 0xA5A5A5A7u, 0xA5A5A5A5u, 0xAFB5A9A5u, 0xA5A5A5A6u, 0xA7A5A5A5u, 0xE7D4C2B2u, 0xFFFFFFFBu,
    0xFFFFFFFFu, 0xC3D0DFF1u, 0xBABABABCu, 0xBABABABAu, 0xDBCCC1BBu, 0xC3D0DFE8u, 0xBABABABCu, 0xBABABABAu, 0xD9CCC1BBu, 0xBABCC3D0u,
    0xBABABABAu, 0xC3BCBABAu, 0xD3E4DFD0u, 0xBABABDC6u, 0xBABABABAu, 0xBABABABAu, 0xBABABABAu, 0xBABABABAu, 0xBABABABAu, 0xBABABABAu,
    0xBABABABAu, 0xBABABABAu, 0xBABABFBDu, 0xBABABABAu, 0xBABABABAu, 0xBABABABAu, 0xBFC8C3BCu, 0xBABABABAu, 0xBDBABABAu, 0xBABFC9C6u,
    0xBABABABAu, 0xC6BDBABAu, 0xC3D0DDD3u, 0xBABABABCu, 0xBABABABAu, 0xC1C5BDBAu, 0xBABABABBu, 0xBCBABABAu, 0xF1DFD0C3u, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xD6E0EEFDu, 0xCFCFCFD0u, 0xCFCFCFCFu, 0xEADED4D0u, 0xD6E0EEF7u, 0xCFCFCFD0u, 0xCFCFCFCFu, 0xE8DED4D0u, 0xCFD0D6E0u,
    0xCFCFCFCFu, 0xD6D0CFCFu, 0xE4F1EEE0u, 0xCFCFD1D9u, 0xCFCFCFCFu, 0xCFCFCFCFu, 0xCFCFCFCFu, 0xCFCFCFCFu, 0xCFCFCFCFu, 0xCFCFCFCFu,
    0xCFCFCFCFu, 0xCFCFCFCFu, 0xCFCFD3D1u, 0xCFCFCFCFu, 0xCFCFCFCFu, 0xCFCFCFCFu, 0xD3DAD6D0u, 0xCFCFCFCFu, 0xD1CFCFCFu, 0xCFD3DBD9u,
    0xCFCFCFCFu, 0xD9D1CFCFu, 0xD6E0ECE4u, 0xCFCFCFD0u, 0xCFCFCFCFu, 0xD4D8D1CFu, 0xCFCFCFD0u, 0xD0CFCFCFu, 0xFDEEE0D6u, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xEAF3FEFFu, 0xE4E4E4E5u, 0xE4E4E4E4u, 0xFBF0E9E5u, 0xEAF3FEFFu, 0xE4E4E4E5u, 0xE4E4E4E4u, 0xF9F0E9E5u, 0xE4E5EAF3u,
    0xE4E4E4E4u, 0xEAE5E4E4u, 0xF5FFFEF3u, 0xE4E4E6ECu, 0xE4E4E4E4u, 0xE4E4E4E4u, 0xE4E4E4E4u, 0xE4E4E4E4u, 0xE4E4E4E4u, 0xE4E4E4E4u,
    0xE4E4E4E4u, 0xE4E4E4E4u, 0xE4E5E7E6u, 0xE4E4E4E4u, 0xE4E4E4E4u, 0xE4E4E4E4u, 0xE7EDEAE5u, 0xE4E4E4E5u, 0xE6E4E4E4u, 0xE5E7EEECu,
    0xE4E4E4E4u, 0xECE6E4E4u, 0xEAF3FCF5u, 0xE4E4E4E5u, 0xE4E4E4E4u, 0xE9EBE6E4u, 0xE4E4E4E5u, 0xE5E4E4E4u, 0xFFFEF3EAu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFAFAFAFBu, 0xFAFAFAFAu, 0xFFFFFDFAu, 0xFFFFFFFFu, 0xFAFAFAFBu, 0xFAFAFAFAu, 0xFFFFFDFAu, 0xFAFBFFFFu,
    0xFAFAFAFAu, 0xFFFBFAFAu, 0xFFFFFFFFu, 0xFAFAFBFFu, 0xFAFAFAFAu, 0xFAFAFAFAu, 0xFAFAFAFAu, 0xFAFAFAFAu, 0xFAFAFAFAu, 0xFAFAFAFAu,
    0xFAFAFAFAu, 0xFAFAFAFAu, 0xFAFAFCFBu, 0xFAFAFAFAu, 0xFAFAFAFAu, 0xFAFAFAFAu, 0xFCFFFFFBu, 0xFAFAFAFAu, 0xFBFAFAFAu, 0xFAFCFFFFu,
    0xFAFAFAFAu, 0xFFFBFAFAu, 0xFFFFFFFFu, 0xFAFAFAFBu, 0xFAFAFAFAu, 0xFDFFFBFAu, 0xFAFAFAFAu, 0xFBFAFAFAu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu,
    0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu, 0xFFFFFFFFu
);
// END CN_TEXT_CONFIG

const float PI  = 3.14159265359;
const float TAU = 6.28318530718;

// ───────────────────────── utilities & noise ─────────────────────────

float sat(float x) { return clamp(x, 0.0, 1.0); }
vec3  sat3(vec3 x) { return clamp(x, 0.0, 1.0); }

mat2 rot2(float a) {
    float c = cos(a), s = sin(a);
    return mat2(c, -s, s, c);
}

float hash11(float p) {
    p = fract(p * 0.1031);
    p *= p + 33.33;
    p *= p + p;
    return fract(p);
}

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

vec2 hash22(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.xx + p3.yz) * p3.zy);
}

float vnoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float a = hash12(i);
    float b = hash12(i + vec2(1.0, 0.0));
    float c = hash12(i + vec2(0.0, 1.0));
    float d = hash12(i + vec2(1.0, 1.0));
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

float fbm5(vec2 p) {
    float v = 0.0;
    float a = 0.5;
    mat2 m = mat2(0.80, -0.60, 0.60, 0.80);
    for (int i = 0; i < 5; i++) {
        v += a * vnoise(p);
        p = m * p * 2.06 + vec2(13.7, 7.9);
        a *= 0.5;
    }
    return v;
}

float fbm3(vec2 p) {
    float v = 0.0;
    float a = 0.5;
    mat2 m = mat2(0.80, -0.60, 0.60, 0.80);
    for (int i = 0; i < 3; i++) {
        v += a * vnoise(p);
        p = m * p * 2.08 + vec2(5.3, 11.1);
        a *= 0.5;
    }
    return v;
}

// NTSC YIQ conversions for authentic VHS low-bandwidth chroma bleed & luminance ringing
vec3 rgb2yiq(vec3 c) {
    return vec3(
        dot(c, vec3( 0.299,  0.587,  0.114)),
        dot(c, vec3( 0.596, -0.274, -0.322)),
        dot(c, vec3( 0.211, -0.523,  0.312))
    );
}

vec3 yiq2rgb(vec3 y) {
    return vec3(
        dot(y, vec3(1.0,  0.956,  0.621)),
        dot(y, vec3(1.0, -0.272, -0.647)),
        dot(y, vec3(1.0, -1.106,  1.703))
    );
}

// ───────────────────────── 2D SDF primitives ─────────────────────────

float sdBox(vec2 p, vec2 b) {
    vec2 d = abs(p) - b;
    return length(max(d, 0.0)) + min(max(d.x, d.y), 0.0);
}

float sdRoundBox(vec2 p, vec2 b, float r) {
    return sdBox(p, b - vec2(r)) - r;
}

float sdSegment(vec2 p, vec2 a, vec2 b) {
    vec2 pa = p - a, ba = b - a;
    float h = clamp(dot(pa, ba) / max(dot(ba, ba), 1e-6), 0.0, 1.0);
    return length(pa - ba * h);
}

float sdCapsule(vec2 p, vec2 a, vec2 b, float r) {
    return sdSegment(p, a, b) - r;
}

float sdCircleRing(vec2 p, vec2 c, float rOut, float rIn) {
    float l = length(p - c);
    return max(l - rOut, -(l - rIn));
}

float sdEllipseRing(vec2 p, vec2 c, vec2 s, float rOut, float rIn) {
    float l = length((p - c) * s);
    return max(l - rOut, -(l - rIn)) / max(s.x, s.y);
}

// ─────────────── Baked Font SDF Decoder & Procedural Fallback ───────────────

#if CN_USE_BAKED_SDF == 1

float fetchSdfTexel(int x, int y) {
    int idx = y * CN_SDF_W + x;
    uint word = CN_SDF_DATA[idx >> 2];
    uint byteVal = (word >> uint((idx & 3) << 3)) & 255u;
    return (float(byteVal) * (2.0 / 255.0) - 1.0) * CN_SDF_RANGE;
}

float sdBakedText2D(vec2 p) {
    const vec2 halfExt = vec2(CN_SDF_HALF_X, CN_SDF_HALF_Y);
    vec2 uv = (p + halfExt) / (2.0 * halfExt);
    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
        return sdBox(p, halfExt) + CN_SDF_RANGE * 0.65;
    }
    vec2 fc = uv * vec2(float(CN_SDF_W), float(CN_SDF_H)) - 0.5;
    ivec2 i0 = clamp(ivec2(floor(fc)), ivec2(0), ivec2(CN_SDF_W - 1, CN_SDF_H - 1));
    ivec2 i1 = min(i0 + ivec2(1), ivec2(CN_SDF_W - 1, CN_SDF_H - 1));
    vec2 f = clamp(fc - vec2(i0), 0.0, 1.0);
    float d00 = fetchSdfTexel(i0.x, i0.y);
    float d10 = fetchSdfTexel(i1.x, i0.y);
    float d01 = fetchSdfTexel(i0.x, i1.y);
    float d11 = fetchSdfTexel(i1.x, i1.y);
    return mix(mix(d00, d10, f.x), mix(d01, d11, f.x), f.y);
}

float sdEmblem2D(vec2 p) {
    const vec2 frameHalf = vec2(CN_FRAME_HALF_X, 0.116);
    float outer  = sdRoundBox(p, frameHalf, 0.028);
    float inner  = sdRoundBox(p, frameHalf - vec2(0.027, 0.025), 0.011);
    float dFrame = max(outer, -inner);

    // Fast reject outside the outer frame (zero SDF texture fetches for background pixels!)
    if (outer > 0.06) return outer;

    float dText = sdBakedText2D(p);
    return min(dFrame, max(dText, outer));
}

#else

// 70s Retro Rounded-Bauhaus ASCII SDF Font (used when --font builtin is selected)
// Supports A-Z, a-z, 0-9, space, '-', '.', '/', '!', '+', '_' in the exact
// bold, chunky, flat-baseline aesthetic of a vintage 70s rounded emblem.

float glyphAdvance(int ch) {
    if (ch == 32) return 0.044; // ' '
    if (ch == 33 || ch == 46 || ch == 73 || ch == 105 || ch == 106 || ch == 108) return 0.042; // ! . I i j l
    if (ch == 114 || ch == 116 || ch == 102 || ch == 45 || ch == 47 || ch == 49) return 0.058; // r t f - / 1
    if (ch == 77 || ch == 87 || ch == 109 || ch == 119) return 0.118; // M W m w
    if (ch == 70 || ch == 76 || ch == 69 || ch == 80 || ch == 74) return 0.072; // F L E P J
    if (ch == 84 || ch == 89 || ch == 86 || ch == 88 || ch == 90) return 0.082; // T Y V X Z
    return 0.084; // standard bold Bauhaus glyph width
}

float sdGlyph70s(vec2 q, int ch) {
    const float yBot = -0.066;
    const float w    = 0.0132;
    float d = 1e5;

    // ── Space
    if (ch <= 32) return 1e5;

    // ── Punctuation
    if (ch == 45) return sdCapsule(q, vec2(-0.018, -0.014), vec2(0.018, -0.014), w * 0.85); // '-'
    if (ch == 46) return length(q - vec2(0.0, -0.052)) - 0.014;                            // '.'
    if (ch == 95) return sdCapsule(q, vec2(-0.028, -0.056), vec2(0.028, -0.056), w * 0.78); // '_'
    if (ch == 43) { // '+'
        return min(sdCapsule(q, vec2(-0.022, -0.014), vec2(0.022, -0.014), w * 0.82),
                   sdCapsule(q, vec2(0.0, -0.036), vec2(0.0, 0.008), w * 0.82));
    }
    if (ch == 47) return sdCapsule(q, vec2(-0.018, -0.058), vec2(0.018, 0.056), w * 0.88); // '/'
    if (ch == 33) { // '!'
        float st = sdCapsule(q, vec2(0.0, -0.018), vec2(0.0, 0.056), w * 0.95);
        float dt = length(q - vec2(0.0, -0.052)) - 0.014;
        return min(st, dt);
    }

    // ── Lowercase a..z (true chunky 70s Bauhaus lowercase!)
    if (ch == 97) { // 'a'
        float bowl = sdEllipseRing(q, vec2(-0.002, -0.022), vec2(1.0, 0.94), 0.0375, 0.0105);
        float stem = sdBox(q - vec2(0.0255, -0.030), vec2(0.0125, 0.036));
        d = min(bowl, stem);
    } else if (ch == 98) { // 'b'
        float stem = sdBox(q - vec2(-0.024, -0.003), vec2(0.013, 0.063));
        float bowl = sdCircleRing(q, vec2(0.002, -0.023), 0.037, 0.011);
        d = min(stem, bowl);
    } else if (ch == 99) { // 'c'
        float ring = sdCircleRing(q, vec2(0.002, -0.023), 0.0375, 0.0115);
        float cut  = sdBox(q - vec2(0.028, -0.023), vec2(0.022, 0.014));
        d = max(ring, -cut);
    } else if (ch == 100) { // 'd'
        float stem = sdBox(q - vec2(0.024, -0.003), vec2(0.013, 0.063));
        float bowl = sdCircleRing(q, vec2(-0.002, -0.023), 0.037, 0.011);
        d = min(stem, bowl);
    } else if (ch == 101) { // 'e' (crisp 70s Bauhaus 'e' with clear upper D-counter & open lower-right)
        float ring = sdCircleRing(q, vec2(0.0, -0.024), 0.041, 0.0185);
        float cut  = sdBox(q - vec2(0.025, -0.043), vec2(0.025, 0.0115));
        float bar  = sdBox(q - vec2(0.002, -0.024), vec2(0.033, 0.0070));
        d = min(max(ring, -cut), bar);
    } else if (ch == 102) { // 'f' (tall bold stem + rounded arm)
        float stem = sdCapsule(q, vec2(-0.006, -0.060), vec2(-0.006, 0.044), w);
        vec2 qa    = q - vec2(0.014, 0.044);
        float hook = max(abs(length(qa) - 0.020) - w, -qa.y);
        float bar  = sdCapsule(q, vec2(-0.018, 0.004), vec2(0.018, 0.004), w * 0.88);
        d = min(min(stem, hook), bar);
    } else if (ch == 103) { // 'g'
        float bowl = sdCircleRing(q, vec2(-0.002, -0.015), 0.034, 0.010);
        float stem = sdBox(q - vec2(0.022, -0.036), vec2(0.012, 0.030));
        float tail = sdCapsule(q, vec2(-0.020, -0.056), vec2(0.018, -0.056), w * 0.85);
        d = min(min(bowl, stem), tail);
    } else if (ch == 104) { // 'h'
        float l1 = sdCapsule(q, vec2(-0.022, -0.060), vec2(-0.022, 0.056), w);
        float l2 = sdCapsule(q, vec2( 0.022, -0.060), vec2( 0.022, -0.006), w);
        vec2 ap  = q - vec2(0.0, -0.006);
        float ar = max(abs(length(ap) - 0.022) - w, -ap.y);
        d = min(min(l1, l2), ar);
    } else if (ch == 105) { // 'i'
        float stem = sdBox(q - vec2(0.0, -0.026), vec2(0.0132, 0.040));
        float dotI = length(q - vec2(0.0, 0.044)) - 0.0152;
        d = min(stem, dotI);
    } else if (ch == 106) { // 'j'
        float stem = sdCapsule(q, vec2(0.006, -0.048), vec2(0.006, 0.004), w);
        float hook = sdCapsule(q, vec2(-0.014, -0.056), vec2(0.006, -0.056), w * 0.85);
        float dotJ = length(q - vec2(0.006, 0.044)) - 0.0148;
        d = min(min(stem, hook), dotJ);
    } else if (ch == 107) { // 'k'
        float stem = sdCapsule(q, vec2(-0.022, -0.060), vec2(-0.022, 0.056), w);
        float up   = sdCapsule(q, vec2(-0.014, -0.022), vec2( 0.022, 0.009), w * 0.94);
        float dn   = sdCapsule(q, vec2(-0.006, -0.016), vec2( 0.024, -0.060), w * 0.94);
        d = min(stem, min(up, dn));
    } else if (ch == 108) { // 'l'
        d = sdBox(q - vec2(0.0, -0.002), vec2(0.0132, 0.064));
    } else if (ch == 109) { // 'm' (signature chunky double-arch!)
        float l1 = sdCapsule(q, vec2(-0.042, -0.060), vec2(-0.042, -0.006), w);
        float l2 = sdCapsule(q, vec2( 0.000, -0.060), vec2( 0.000, -0.006), w);
        float l3 = sdCapsule(q, vec2( 0.042, -0.060), vec2( 0.042, -0.006), w);
        vec2 a1p = q - vec2(-0.021, -0.006);
        float a1 = max(abs(length(a1p) - 0.021) - w, -a1p.y);
        vec2 a2p = q - vec2( 0.021, -0.006);
        float a2 = max(abs(length(a2p) - 0.021) - w, -a2p.y);
        d = min(min(l1, min(l2, l3)), min(a1, a2));
    } else if (ch == 110) { // 'n'
        float l1 = sdCapsule(q, vec2(-0.022, -0.060), vec2(-0.022, -0.006), w);
        float l2 = sdCapsule(q, vec2( 0.022, -0.060), vec2( 0.022, -0.006), w);
        vec2 ap  = q - vec2(0.0, -0.006);
        float ar = max(abs(length(ap) - 0.022) - w, -ap.y);
        d = min(min(l1, l2), ar);
    } else if (ch == 111) { // 'o'
        d = sdCircleRing(q, vec2(0.0, -0.023), 0.038, 0.012);
    } else if (ch == 112) { // 'p'
        float stem = sdBox(q - vec2(-0.024, -0.032), vec2(0.013, 0.038));
        float bowl = sdCircleRing(q, vec2(0.002, -0.018), 0.035, 0.0105);
        d = min(stem, bowl);
    } else if (ch == 113) { // 'q'
        float stem = sdBox(q - vec2(0.024, -0.032), vec2(0.013, 0.038));
        float bowl = sdCircleRing(q, vec2(-0.002, -0.018), 0.035, 0.0105);
        d = min(stem, bowl);
    } else if (ch == 114) { // 'r'
        float stem = sdBox(q - vec2(-0.014, -0.033), vec2(0.013, 0.033));
        vec2 qa    = q - vec2(0.008, -0.013);
        float arch = max(max(abs(length(qa) - 0.022) - 0.0125, -qa.y), qa.x - 0.020);
        d = min(stem, arch);
    } else if (ch == 115) { // 's'
        float top = sdCapsule(q, vec2(-0.020,  0.004), vec2( 0.020,  0.004), w * 0.88);
        float mid = sdCapsule(q, vec2(-0.020, -0.023), vec2( 0.020, -0.023), w * 0.88);
        float bot = sdCapsule(q, vec2(-0.020, -0.052), vec2( 0.020, -0.052), w * 0.88);
        float lft = sdCapsule(q, vec2(-0.020,  0.004), vec2(-0.020, -0.023), w * 0.88);
        float rgt = sdCapsule(q, vec2( 0.020, -0.023), vec2( 0.020, -0.052), w * 0.88);
        d = min(min(top, mid), min(bot, min(lft, rgt)));
    } else if (ch == 116) { // 't'
        float stem = sdCapsule(q, vec2(-0.004, -0.052), vec2(-0.004, 0.052), w);
        float bar  = sdCapsule(q, vec2(-0.020,  0.012), vec2( 0.018, 0.012), w * 0.88);
        float foot = sdCapsule(q, vec2(-0.004, -0.054), vec2( 0.016, -0.054), w * 0.88);
        d = min(min(stem, bar), foot);
    } else if (ch == 117) { // 'u'
        float l1 = sdCapsule(q, vec2(-0.022,  0.004), vec2(-0.022, -0.036), w);
        float l2 = sdCapsule(q, vec2( 0.022,  0.004), vec2( 0.022, -0.060), w);
        vec2 ap  = q - vec2(0.0, -0.036);
        float ar = max(abs(length(ap) - 0.022) - w, ap.y);
        d = min(min(l1, l2), ar);
    } else if (ch == 118) { // 'v'
        d = min(sdCapsule(q, vec2(-0.026, 0.004), vec2(0.0, -0.056), w * 0.95),
                sdCapsule(q, vec2( 0.026, 0.004), vec2(0.0, -0.056), w * 0.95));
    } else if (ch == 119) { // 'w'
        float l1 = sdCapsule(q, vec2(-0.042,  0.004), vec2(-0.042, -0.036), w);
        float l2 = sdCapsule(q, vec2( 0.000,  0.004), vec2( 0.000, -0.036), w);
        float l3 = sdCapsule(q, vec2( 0.042,  0.004), vec2( 0.042, -0.036), w);
        vec2 a1p = q - vec2(-0.021, -0.036);
        float a1 = max(abs(length(a1p) - 0.021) - w, a1p.y);
        vec2 a2p = q - vec2( 0.021, -0.036);
        float a2 = max(abs(length(a2p) - 0.021) - w, a2p.y);
        d = min(min(l1, min(l2, l3)), min(a1, a2));
    } else if (ch == 120) { // 'x'
        d = min(sdCapsule(q, vec2(-0.024, 0.004), vec2( 0.024, -0.058), w * 0.95),
                sdCapsule(q, vec2( 0.024, 0.004), vec2(-0.024, -0.058), w * 0.95));
    } else if (ch == 121) { // 'y'
        float l1 = sdCapsule(q, vec2(-0.024, 0.004), vec2(0.0, -0.032), w * 0.95);
        float l2 = sdCapsule(q, vec2( 0.024, 0.004), vec2(-0.012, -0.060), w * 0.95);
        d = min(l1, l2);
    } else if (ch == 122) { // 'z'
        float t1 = sdCapsule(q, vec2(-0.024,  0.004), vec2( 0.024,  0.004), w * 0.88);
        float dg = sdCapsule(q, vec2( 0.024,  0.004), vec2(-0.024, -0.054), w * 0.88);
        float b1 = sdCapsule(q, vec2(-0.024, -0.054), vec2( 0.024, -0.054), w * 0.88);
        d = min(t1, min(dg, b1));
    }

    // ── Uppercase A..Z (bold 70s geometric capitals!)
    else if (ch == 65) { // 'A'
        float l1 = sdCapsule(q, vec2(-0.028, -0.060), vec2(0.0, 0.056), w * 0.95);
        float l2 = sdCapsule(q, vec2( 0.028, -0.060), vec2(0.0, 0.056), w * 0.95);
        float mb = sdCapsule(q, vec2(-0.018, -0.018), vec2(0.018, -0.018), w * 0.85);
        d = min(min(l1, l2), mb);
    } else if (ch == 66) { // 'B'
        float st = sdBox(q - vec2(-0.022, -0.003), vec2(0.013, 0.063));
        float b1 = sdCircleRing(q, vec2(-0.002,  0.026), 0.033, 0.009);
        float b2 = sdCircleRing(q, vec2( 0.000, -0.028), 0.036, 0.010);
        d = min(st, min(max(b1, -q.x - 0.022), max(b2, -q.x - 0.022)));
    } else if (ch == 67) { // 'C'
        float r = sdEllipseRing(q, vec2(0.004, -0.003), vec2(1.0, 0.72), 0.044, 0.016);
        float c = sdBox(q - vec2(0.036, -0.003), vec2(0.024, 0.026));
        d = max(r, -c);
    } else if (ch == 68) { // 'D'
        float st = sdBox(q - vec2(-0.022, -0.003), vec2(0.013, 0.063));
        float r  = sdEllipseRing(q, vec2(-0.010, -0.003), vec2(1.0, 0.72), 0.045, 0.017);
        d = min(st, max(r, -q.x - 0.014));
    } else if (ch == 69) { // 'E'
        float st = sdBox(q - vec2(-0.020, -0.003), vec2(0.013, 0.063));
        float t1 = sdBox(q - vec2(0.004,  0.048), vec2(0.026, 0.012));
        float m1 = sdBox(q - vec2(0.000, -0.002), vec2(0.022, 0.0115));
        float b1 = sdBox(q - vec2(0.004, -0.054), vec2(0.026, 0.012));
        d = min(min(st, t1), min(m1, b1));
    } else if (ch == 70) { // 'F'
        float st = sdBox(q - vec2(-0.020, -0.003), vec2(0.013, 0.063));
        float t1 = sdBox(q - vec2(0.004,  0.048), vec2(0.026, 0.012));
        float m1 = sdBox(q - vec2(0.000, -0.002), vec2(0.022, 0.0115));
        d = min(st, min(t1, m1));
    } else if (ch == 71) { // 'G'
        float r = sdEllipseRing(q, vec2(0.002, -0.003), vec2(1.0, 0.72), 0.044, 0.016);
        float c = sdBox(q - vec2(0.036, 0.016), vec2(0.024, 0.022));
        float b = sdBox(q - vec2(0.016, -0.008), vec2(0.020, 0.011));
        d = min(max(r, -c), b);
    } else if (ch == 72) { // 'H'
        float l1 = sdBox(q - vec2(-0.024, -0.003), vec2(0.013, 0.063));
        float l2 = sdBox(q - vec2( 0.024, -0.003), vec2(0.013, 0.063));
        float mb = sdBox(q - vec2( 0.000, -0.003), vec2(0.024, 0.012));
        d = min(min(l1, l2), mb);
    } else if (ch == 73) { // 'I'
        d = sdBox(q - vec2(0.0, -0.003), vec2(0.0135, 0.063));
    } else if (ch == 74) { // 'J'
        float st = sdCapsule(q, vec2(0.014, -0.032), vec2(0.014, 0.056), w);
        vec2 ap  = q - vec2(-0.006, -0.032);
        float ar = max(abs(length(ap) - 0.020) - w, ap.y);
        d = min(st, ar);
    } else if (ch == 75) { // 'K'
        float st = sdBox(q - vec2(-0.022, -0.003), vec2(0.013, 0.063));
        float u1 = sdCapsule(q, vec2(-0.016, -0.006), vec2(0.026, 0.054), w * 0.94);
        float d1 = sdCapsule(q, vec2(-0.008, -0.002), vec2(0.026, -0.060), w * 0.94);
        d = min(st, min(u1, d1));
    } else if (ch == 76) { // 'L'
        float st = sdBox(q - vec2(-0.020, -0.003), vec2(0.013, 0.063));
        float b1 = sdBox(q - vec2( 0.004, -0.054), vec2(0.026, 0.012));
        d = min(st, b1);
    } else if (ch == 77) { // 'M' (tall rounded double-arch M)
        float l1 = sdCapsule(q, vec2(-0.043, -0.060), vec2(-0.043, 0.030), w);
        float l2 = sdCapsule(q, vec2( 0.000, -0.060), vec2( 0.000, 0.030), w);
        float l3 = sdCapsule(q, vec2( 0.043, -0.060), vec2( 0.043, 0.030), w);
        vec2 a1p = q - vec2(-0.0215, 0.030);
        float a1 = max(abs(length(a1p) - 0.0215) - w, -a1p.y);
        vec2 a2p = q - vec2( 0.0215, 0.030);
        float a2 = max(abs(length(a2p) - 0.0215) - w, -a2p.y);
        d = min(min(l1, min(l2, l3)), min(a1, a2));
    } else if (ch == 78) { // 'N'
        float l1 = sdBox(q - vec2(-0.024, -0.003), vec2(0.0125, 0.063));
        float l2 = sdBox(q - vec2( 0.024, -0.003), vec2(0.0125, 0.063));
        float dg = sdCapsule(q, vec2(-0.022, 0.048), vec2(0.022, -0.054), w * 0.92);
        d = min(min(l1, l2), dg);
    } else if (ch == 79) { // 'O'
        d = sdEllipseRing(q, vec2(0.0, -0.003), vec2(1.0, 0.72), 0.044, 0.016);
    } else if (ch == 80) { // 'P'
        float st = sdBox(q - vec2(-0.022, -0.003), vec2(0.013, 0.063));
        float b1 = sdCircleRing(q, vec2(-0.002, 0.023), 0.036, 0.010);
        d = min(st, max(b1, -q.x - 0.020));
    } else if (ch == 81) { // 'Q'
        float o1 = sdEllipseRing(q, vec2(0.0, -0.003), vec2(1.0, 0.72), 0.044, 0.016);
        float tl = sdCapsule(q, vec2(0.008, -0.024), vec2(0.034, -0.060), w * 0.85);
        d = min(o1, tl);
    } else if (ch == 82) { // 'R'
        float st = sdBox(q - vec2(-0.022, -0.003), vec2(0.013, 0.063));
        float b1 = sdCircleRing(q, vec2(-0.002, 0.024), 0.035, 0.010);
        float lg = sdCapsule(q, vec2(0.002, -0.006), vec2(0.026, -0.060), w * 0.95);
        d = min(min(st, max(b1, -q.x - 0.020)), lg);
    } else if (ch == 83) { // 'S'
        float t1 = sdCapsule(q, vec2(-0.022,  0.048), vec2( 0.022,  0.048), w * 0.92);
        float m1 = sdCapsule(q, vec2(-0.022, -0.002), vec2( 0.022, -0.002), w * 0.92);
        float b1 = sdCapsule(q, vec2(-0.022, -0.052), vec2( 0.022, -0.052), w * 0.92);
        float lf = sdCapsule(q, vec2(-0.022,  0.048), vec2(-0.022, -0.002), w * 0.92);
        float rg = sdCapsule(q, vec2( 0.022, -0.002), vec2( 0.022, -0.052), w * 0.92);
        d = min(min(t1, m1), min(b1, min(lf, rg)));
    } else if (ch == 84) { // 'T' (bold iconic 70s capital T — bold 70s geometric capital T)
        float top = sdRoundBox(q - vec2(0.0, 0.049), vec2(0.039, 0.0135), 0.005);
        float st  = sdBox(q - vec2(0.0, -0.008), vec2(0.014, 0.058));
        d = min(top, st);
    } else if (ch == 85) { // 'U'
        float l1 = sdCapsule(q, vec2(-0.024,  0.052), vec2(-0.024, -0.030), w);
        float l2 = sdCapsule(q, vec2( 0.024,  0.052), vec2( 0.024, -0.030), w);
        vec2 ap  = q - vec2(0.0, -0.030);
        float ar = max(abs(length(ap) - 0.024) - w, ap.y);
        d = min(min(l1, l2), ar);
    } else if (ch == 86) { // 'V'
        d = min(sdCapsule(q, vec2(-0.028, 0.052), vec2(0.0, -0.056), w * 0.96),
                sdCapsule(q, vec2( 0.028, 0.052), vec2(0.0, -0.056), w * 0.96));
    } else if (ch == 87) { // 'W'
        float l1 = sdCapsule(q, vec2(-0.043,  0.052), vec2(-0.043, -0.032), w);
        float l2 = sdCapsule(q, vec2( 0.000,  0.052), vec2( 0.000, -0.032), w);
        float l3 = sdCapsule(q, vec2( 0.043,  0.052), vec2( 0.043, -0.032), w);
        vec2 a1p = q - vec2(-0.0215, -0.032);
        float a1 = max(abs(length(a1p) - 0.0215) - w, a1p.y);
        vec2 a2p = q - vec2( 0.0215, -0.032);
        float a2 = max(abs(length(a2p) - 0.0215) - w, a2p.y);
        d = min(min(l1, min(l2, l3)), min(a1, a2));
    } else if (ch == 88) { // 'X'
        d = min(sdCapsule(q, vec2(-0.026, 0.052), vec2( 0.026, -0.058), w * 0.95),
                sdCapsule(q, vec2( 0.026, 0.052), vec2(-0.026, -0.058), w * 0.95));
    } else if (ch == 89) { // 'Y'
        float l1 = sdCapsule(q, vec2(-0.028, 0.052), vec2(0.0, -0.004), w * 0.95);
        float l2 = sdCapsule(q, vec2( 0.028, 0.052), vec2(0.0, -0.004), w * 0.95);
        float st = sdBox(q - vec2(0.0, -0.035), vec2(0.0135, 0.031));
        d = min(min(l1, l2), st);
    } else if (ch == 90) { // 'Z'
        float t1 = sdBox(q - vec2(0.0,  0.049), vec2(0.032, 0.012));
        float dg = sdCapsule(q, vec2(0.024, 0.048), vec2(-0.024, -0.054), w * 0.92);
        float b1 = sdBox(q - vec2(0.0, -0.054), vec2(0.032, 0.012));
        d = min(t1, min(dg, b1));
    }

    // ── Digits 0..9
    else if (ch == 48) { // '0'
        d = sdEllipseRing(q, vec2(0.0, -0.003), vec2(1.0, 0.72), 0.042, 0.015);
    } else if (ch == 49) { // '1'
        float st = sdBox(q - vec2(0.004, -0.003), vec2(0.013, 0.063));
        float fl = sdCapsule(q, vec2(-0.016, 0.036), vec2(0.004, 0.052), w * 0.85);
        d = min(st, fl);
    } else if (ch == 50) { // '2'
        float t1 = sdCapsule(q, vec2(-0.022,  0.048), vec2( 0.022,  0.048), w * 0.90);
        float rg = sdCapsule(q, vec2( 0.022,  0.048), vec2( 0.022, -0.002), w * 0.90);
        float m1 = sdCapsule(q, vec2(-0.022, -0.002), vec2( 0.022, -0.002), w * 0.90);
        float lf = sdCapsule(q, vec2(-0.022, -0.002), vec2(-0.022, -0.052), w * 0.90);
        float b1 = sdCapsule(q, vec2(-0.022, -0.052), vec2( 0.024, -0.052), w * 0.90);
        d = min(min(t1, rg), min(m1, min(lf, b1)));
    } else if (ch == 51) { // '3'
        float t1 = sdCapsule(q, vec2(-0.022,  0.048), vec2( 0.022,  0.048), w * 0.90);
        float m1 = sdCapsule(q, vec2(-0.012, -0.002), vec2( 0.022, -0.002), w * 0.90);
        float b1 = sdCapsule(q, vec2(-0.022, -0.052), vec2( 0.022, -0.052), w * 0.90);
        float rg = sdCapsule(q, vec2( 0.022,  0.048), vec2( 0.022, -0.052), w * 0.90);
        d = min(min(t1, m1), min(b1, rg));
    } else if (ch == 52) { // '4'
        float lf = sdCapsule(q, vec2(-0.022,  0.052), vec2(-0.022, -0.004), w * 0.92);
        float m1 = sdCapsule(q, vec2(-0.022, -0.004), vec2( 0.024, -0.004), w * 0.92);
        float rg = sdCapsule(q, vec2( 0.018,  0.052), vec2( 0.018, -0.060), w * 0.92);
        d = min(lf, min(m1, rg));
    } else if (ch == 53) { // '5'
        float t1 = sdCapsule(q, vec2(-0.022,  0.048), vec2( 0.022,  0.048), w * 0.90);
        float lf = sdCapsule(q, vec2(-0.022,  0.048), vec2(-0.022, -0.002), w * 0.90);
        float m1 = sdCapsule(q, vec2(-0.022, -0.002), vec2( 0.022, -0.002), w * 0.90);
        float rg = sdCapsule(q, vec2( 0.022, -0.002), vec2( 0.022, -0.052), w * 0.90);
        float b1 = sdCapsule(q, vec2(-0.022, -0.052), vec2( 0.022, -0.052), w * 0.90);
        d = min(min(t1, lf), min(m1, min(rg, b1)));
    } else if (ch == 54) { // '6'
        float lf = sdCapsule(q, vec2(-0.022,  0.048), vec2(-0.022, -0.026), w * 0.92);
        float t1 = sdCapsule(q, vec2(-0.022,  0.048), vec2( 0.020,  0.048), w * 0.90);
        float b1 = sdCircleRing(q, vec2(0.0, -0.026), 0.036, 0.011);
        d = min(min(lf, t1), b1);
    } else if (ch == 55) { // '7'
        float t1 = sdBox(q - vec2(0.0, 0.049), vec2(0.032, 0.012));
        float dg = sdCapsule(q, vec2(0.022, 0.048), vec2(-0.010, -0.060), w * 0.94);
        d = min(t1, dg);
    } else if (ch == 56) { // '8'
        float b1 = sdCircleRing(q, vec2(0.0,  0.024), 0.034, 0.0095);
        float b2 = sdCircleRing(q, vec2(0.0, -0.026), 0.037, 0.0110);
        d = min(b1, b2);
    } else if (ch == 57) { // '9'
        float rg = sdCapsule(q, vec2(0.022,  0.022), vec2(0.022, -0.052), w * 0.92);
        float b1 = sdCapsule(q, vec2(-0.020, -0.052), vec2(0.022, -0.052), w * 0.90);
        float t1 = sdCircleRing(q, vec2(0.0,  0.022), 0.036, 0.011);
        d = min(min(rg, b1), t1);
    }

    // Crisp flat baseline alignment matching the vintage rounded emblem
    return max(d, -q.y + yBot);
}

// Compute auto-fitted rounded-rectangle half-width and scale for any CN_TEXT
vec2 emblemMetrics() {
    float totalW = 0.0;
    const float kern = 0.006;
    for (int i = 0; i < 16; i++) {
        if (i >= CN_TEXT_LEN) break;
        totalW += glyphAdvance(CN_TEXT[i]);
        if (i + 1 < CN_TEXT_LEN) totalW += kern;
    }
    // Scale down smoothly if text is very long (> 0.68 width), otherwise keep full chunky size
    float textScale = min(1.0, 0.68 / max(totalW, 0.001));
    float frameHalfX = clamp(totalW * textScale * 0.5 + 0.066, 0.25, 0.425);
    return vec2(frameHalfX, textScale);
}

float sdEmblem2D(vec2 p) {
    vec2 met = emblemMetrics();
    vec2 frameHalf = vec2(met.x, 0.116);
    float outer  = sdRoundBox(p, frameHalf, 0.028);
    float inner  = sdRoundBox(p, frameHalf - vec2(0.027, 0.025), 0.011);
    float dFrame = max(outer, -inner);

    // Fast reject outside the outer frame (zero glyph work for background pixels!)
    if (outer > 0.06) return outer;

    float d = dFrame;
    float s = met.y;
    const float kern = 0.006;

    // Reconstruct total unscaled width to center the string
    float totalW = 0.0;
    for (int i = 0; i < 16; i++) {
        if (i >= CN_TEXT_LEN) break;
        totalW += glyphAdvance(CN_TEXT[i]);
        if (i + 1 < CN_TEXT_LEN) totalW += kern;
    }

    vec2 ps = p / s;
    float cursor = -totalW * 0.5;
    for (int i = 0; i < 16; i++) {
        if (i >= CN_TEXT_LEN) break;
        int ch = CN_TEXT[i];
        float adv = glyphAdvance(ch);
        float cx  = cursor + adv * 0.5;
        cursor += adv + kern;

        // Per-glyph horizontal bounding skip (huge speedup!)
        float dx = abs(ps.x - cx) - (adv * 0.5 + 0.026);
        if (dx * s > d) continue;

        float dg = sdGlyph70s(ps - vec2(cx, 0.0), ch) * s;
        d = min(d, dg);
    }

    // Keep glyphs cleanly clipped inside the outer frame
    return min(dFrame, max(d, outer));
}

#endif

// Slim metallic plate SDF (collapses to a thin dark edge with crisp glints at 90 deg!)
float sdLogoSlab3D(vec3 q) {
    float d2 = sdEmblem2D(q.xy);
    vec2 w = vec2(d2, abs(q.z) - 0.0085);
    float bevel = 0.0024;
    return min(max(w.x, w.y), 0.0) + length(max(w, 0.0)) - bevel;
}

vec3 calcLogoNormal(vec3 p) {
    const vec2 e = vec2(0.0014, -0.0014);
    return normalize(
        e.xyy * sdLogoSlab3D(p + e.xyy) +
        e.yyx * sdLogoSlab3D(p + e.yyx) +
        e.yxy * sdLogoSlab3D(p + e.yxy) +
        e.xxx * sdLogoSlab3D(p + e.xxx)
    );
}

// ───────────── 1. Deep-Contrast Burnt-Amber Cosmic Nebula ─────────────

vec3 evalNebula(vec2 p, float t) {
    float zoom = 1.0 - 0.025 * sin(t * 0.065);
    vec2 q = p * zoom * 1.85;
    vec2 drift1 = vec2(t * 0.012, -t * 0.006);
    vec2 drift2 = vec2(-t * 0.008, t * 0.010);

    vec2 w1 = vec2(
        fbm3(q * 1.18 + drift1 + vec2(1.4, 2.7)),
        fbm3(q * 1.18 + drift2 + vec2(6.2, 4.1))
    );
    float n1   = fbm5(q * 1.38 + w1 * 1.42 + drift1 * 0.45);
    float n2   = fbm3(q * 3.30 - w1 * 0.85 + drift2 * 0.75);
    float fine = fbm3(q * 6.20 + w1 * 0.50 - drift1 * 0.30);

    float rift  = fbm3(p * 1.75 + vec2(2.3, -1.2) + drift2 * 0.25);
    float rawC  = n1 * 0.66 + n2 * 0.24 + fine * 0.14;
    float cloud = smoothstep(0.32, 0.76, rawC) * smoothstep(0.24, 0.68, rift + 0.14);

    float wingBias = 0.78 + 0.38 * smoothstep(0.18, 0.85, abs(p.x));
    cloud = sat(cloud * wingBias);

    vec3 col = vec3(0.016, 0.015, 0.010);

    vec3 darkUmber   = vec3(0.16, 0.12, 0.032);
    vec3 burntOchre  = vec3(0.45, 0.34, 0.088);
    vec3 warmAmber   = vec3(0.64, 0.49, 0.145);

    col = mix(col, darkUmber,  smoothstep(0.04, 0.36, cloud));
    col = mix(col, burntOchre, smoothstep(0.22, 0.68, cloud));
    col = mix(col, warmAmber,  smoothstep(0.56, 0.96, cloud) * (0.55 + 0.45 * n2));

    vec2 rosePos = vec2(0.58 + 0.03 * sin(t * 0.08), 0.15 + 0.02 * cos(t * 0.06));
    float roseMask = exp(-dot(p - rosePos, p - rosePos) * 14.0);
    col += vec3(0.30, 0.10, 0.085) * roseMask * (0.45 + 0.55 * n2);

    col *= 0.86 + 0.24 * fine;

    return col;
}

// ───────────── 2. Authentic Starfield Rarity & Bokeh Orbs ─────────────

vec3 dustLayer(vec2 p, float scale, float seed, float t) {
    vec2 sp = p * scale;
    vec2 id = floor(sp);
    vec2 gv = fract(sp) - 0.5;
    vec3 acc = vec3(0.0);
    for (int oy = -1; oy <= 1; oy++) {
        for (int ox = -1; ox <= 1; ox++) {
            vec2 offs = vec2(float(ox), float(oy));
            vec2 cell = id + offs;
            vec2 rnd  = hash22(cell + seed);
            if (rnd.x < 0.72) continue;
            vec2 pos = offs + (rnd - 0.5) * 0.94;
            float d  = length(gv - pos);
            float tw = 0.70 + 0.30 * sin(t * (2.2 + rnd.y * 3.5) + rnd.x * TAU);
            float sz = 0.042 + 0.042 * pow(rnd.y, 2.5);
            float pt = exp(-(d * d) / (sz * sz)) * (0.26 + 0.78 * pow(rnd.y, 2.2)) * tw;
            acc += vec3(0.98, 0.95, 0.84) * pt;
        }
    }
    return acc;
}

vec3 starLayer(vec2 p, float t, float layerIdx, float speed, float density, float sizeScale, float rarity, bool allowFlare) {
    vec3 acc = vec3(0.0);
    float zCycle = fract(layerIdx * 0.271 + t * speed);
    float depth  = mix(4.8, 0.35, zCycle);
    float fade   = smoothstep(0.0, 0.16, zCycle) * (1.0 - smoothstep(0.86, 1.0, zCycle));

    vec2 sp = p * depth * density + vec2(layerIdx * 19.3, layerIdx * 7.7);
    vec2 id = floor(sp);
    vec2 gv = fract(sp) - 0.5;

    for (int oy = -1; oy <= 1; oy++) {
        for (int ox = -1; ox <= 1; ox++) {
            vec2 offs = vec2(float(ox), float(oy));
            vec2 cell = id + offs;
            vec2 rnd  = hash22(cell + layerIdx * 53.1);
            if (rnd.x < rarity) continue;

            vec2 starPos = offs + (rnd - 0.5) * 0.78;
            vec2 diff = gv - starPos;
            float d = length(diff);

            float twinkle = 0.86 + 0.14 * sin(t * (2.2 + rnd.y * 3.5) + rnd.x * TAU);
            float radius  = (0.020 + 0.044 * pow(rnd.y, 2.0)) * sizeScale / max(depth * 0.50, 0.32);

            float disc = 1.0 - smoothstep(radius * 0.35, radius * 0.82, d);
            float halo = exp(-d / max(radius * 1.15, 1e-4)) * 0.36;

            float flare = 0.0;
            if (allowFlare && rnd.y > 0.91 && zCycle > 0.46) {
                float sx = exp(-abs(diff.x) / max(radius * 0.22, 1e-4)) * exp(-abs(diff.y) / max(radius * 2.2, 1e-4));
                float sy = exp(-abs(diff.y) / max(radius * 0.22, 1e-4)) * exp(-abs(diff.x) / max(radius * 2.2, 1e-4));
                flare = (sx + sy) * 0.95;
            }

            vec3 tint = mix(vec3(1.00, 0.98, 0.94), vec3(1.00, 0.90, 0.66), hash12(cell * 3.1));
            acc += tint * (disc * 0.95 + halo + flare) * fade * twinkle;
        }
    }
    return acc;
}

vec3 evalStars(vec2 p, float t) {
    vec3 stars = vec3(0.0);

    float zoom1 = 1.0 - 0.07 * fract(t * 0.032);
    float zoom2 = 1.0 - 0.07 * fract(t * 0.032 + 0.5);
    stars += dustLayer(p * zoom1, 20.0, 11.7, t) * 0.68;
    stars += dustLayer(rot2(0.45) * p * zoom2, 30.0, 37.3, t) * 0.54;

    stars += starLayer(p, t, 1.0, 0.055, 3.8, 0.78, 0.78, false) * 0.75;
    stars += starLayer(p, t, 2.0, 0.078, 2.5, 1.12, 0.84, true)  * 0.92;
    stars += starLayer(p, t, 3.0, 0.105, 1.5, 1.75, 0.87, true)  * 1.15;

    return stars;
}

// ───────── 3. Broad, Painterly, Saturated Prism Shafts ─────────

float softShaftColumn(vec2 p, float angle, float width, float reach, float freq, float seed, float t) {
    vec2 q = rot2(angle) * p;
    float fan = 1.0 + abs(q.y) * 0.18;
    float u = q.x / max(width * fan, 1e-4);

    float envX = exp(-u * u * 1.45);

    float tipN = vnoise(vec2(q.x * freq * 0.42 + seed * 7.3, seed * 2.1 + t * 0.09));
    float yLen = reach * (0.52 + 0.62 * tipN);
    float yN   = abs(q.y) / max(yLen, 1e-4);
    float envY = (1.0 - smoothstep(0.28, 1.05, yN)) * exp(-yN * 0.45);

    float f1 = vnoise(vec2(q.x * freq + seed * 11.7, q.y * 0.45 - t * 0.14));
    float f2 = vnoise(vec2(q.x * freq * 1.85 + seed * 23.1, q.y * 0.25 + t * 0.08));
    float flutes = 0.42 + 0.58 * smoothstep(0.22, 0.82, f1 * 0.65 + f2 * 0.35);

    return flutes * envX * envY;
}

float faintFenceBars(vec2 p, float angle, float width, float reach, float barFreq, float seed) {
    vec2 q = rot2(angle) * p;
    float envX = exp(-pow(q.x / max(width, 1e-4), 2.0) * 1.6);
    float bCoord = q.x * barFreq + seed;
    float bId    = floor(bCoord);
    float bFrac  = fract(bCoord) - 0.5;
    float bRand  = hash11(bId * 19.7 + seed * 3.1);
    float bar    = 1.0 - smoothstep(0.14, 0.38, abs(bFrac));
    float yLen   = reach * (0.45 + 0.65 * bRand);
    float envY   = 1.0 - smoothstep(0.35, 1.0, abs(q.y) / max(yLen, 1e-4));
    return bar * envX * envY * (0.4 + 0.6 * bRand);
}

vec3 evalPrismRays(vec2 p, float t, float theta) {
    float face  = abs(cos(theta));
    float bloom = smoothstep(0.18, 0.88, face);
    if (bloom < 0.002) return vec3(0.0);

    float swing  = sin(theta) * 0.14;
    float rScale = mix(0.22, 1.10, bloom);
    float wScale = mix(0.38, 1.00, bloom);

    float a1 = -0.10 + swing * 0.25;
    float b1 = softShaftColumn(p - vec2(-0.02, 0.0), a1, 0.22 * wScale, 0.72 * rScale, 18.0, 1.3, t);
    vec2 q1  = rot2(a1) * p;
    vec3 c1  = mix(vec3(0.14, 0.45, 0.86), vec3(0.46, 0.36, 0.78), smoothstep(0.08, 0.48, abs(q1.y)));
    c1 = mix(c1, vec3(0.18, 0.65, 0.68), smoothstep(-0.04, 0.14, q1.x) * 0.48);

    float a2 = 0.47 - swing * 0.30;
    float b2 = softShaftColumn(p - vec2(0.01, -0.02), a2, 0.18 * wScale, 0.78 * rScale, 20.0, 4.9, t);
    vec3 c2  = mix(vec3(0.22, 0.44, 0.86), vec3(0.54, 0.40, 0.80), smoothstep(-0.26, 0.36, p.y));

    float a3 = -1.24 + swing * 0.18;
    float b3 = softShaftColumn(p - vec2(0.04, 0.00), a3, 0.23 * wScale, 0.66 * rScale, 14.0, 8.7, t);
    vec3 c3  = mix(vec3(0.84, 0.74, 0.16), vec3(0.42, 0.76, 0.28), smoothstep(-0.16, 0.18, p.x));

    float fLeft  = faintFenceBars(p - vec2(-0.18, 0.04), -0.15, 0.13 * wScale, 0.36 * rScale, 28.0, 11.4);
    float fRight = faintFenceBars(p - vec2( 0.09, -0.10), -0.09, 0.14 * wScale, 0.46 * rScale, 26.0, 21.7);
    vec3 cFence  = vec3(0.66, 0.62, 0.48);

    vec3 col = c1 * b1 * 0.82
             + c2 * b2 * 0.70
             + c3 * b3 * 0.70
             + cFence * (fLeft * 0.26 + fRight * 0.22);

    float mist = exp(-dot(p * vec2(2.1, 2.6), p * vec2(2.1, 2.6))) * bloom;
    vec3 mistCol = mix(vec3(0.16, 0.50, 0.80), vec3(0.68, 0.70, 0.20), smoothstep(-0.10, 0.24, p.x));
    col += mistCol * mist * 0.36;

    float peak = max(col.r, max(col.g, col.b));
    if (peak > 0.78) {
        col *= (0.78 + 0.16 * tanh((peak - 0.78) * 1.5)) / peak;
    }

    return col * bloom;
}

// ───────── 4. Unified Luminous Ivory 3D Plate Emblem ─────────

vec4 evalLogo3D(vec2 p, float theta) {
    vec3 ro = vec3(0.0, 0.0, 5.60);
    vec3 rd = normalize(vec3(p, -5.45));

    float bDot = dot(ro, rd);
    float disc = bDot * bDot - (dot(ro, ro) - 0.48 * 0.48);
    if (disc < 0.0) return vec4(0.0);

    float sDisc = sqrt(disc);
    float tNear = max(0.0, -bDot - sDisc);
    float tFar  = -bDot + sDisc;

    float spinAng = mod(theta + PI * 0.5, PI) - PI * 0.5;
    mat2 invR = rot2(-spinAng);

    vec3 roL = ro;
    vec3 rdL = rd;
    roL.xz = invR * ro.xz;
    rdL.xz = invR * rd.xz;

    float tHit = tNear;
    bool hit = false;
    for (int i = 0; i < 36; i++) {
        vec3 pos = roL + rdL * tHit;
        float d = sdLogoSlab3D(pos);
        if (d < 0.0006) {
            hit = true;
            break;
        }
        tHit += d * 0.85;
        if (tHit > tFar) break;
    }

    if (!hit) {
        // Gentle VHS CRT phosphor halation softly hugging the bright front-facing logo edges
        float face = abs(cos(theta));
        if (face > 0.28) {
            vec2 sp = vec2(p.x / max(face, 0.28), p.y);
            float d2 = sdEmblem2D(sp);
            float halo = exp(-max(d2, 0.0) * 85.0) * 0.22 * smoothstep(0.28, 0.72, face);
            if (halo > 0.002) {
                vec3 hCol = mix(vec3(0.95, 0.72, 0.42), vec3(0.70, 0.88, 0.82), smoothstep(-0.35, 0.35, sp.x));
                return vec4(hCol, halo);
            }
        }
        return vec4(0.0);
    }

    vec3 pos = roL + rdL * tHit;
    vec3 nL  = calcLogoNormal(pos);

    mat2 fwdR = rot2(spinAng);
    vec3 nW = nL;
    nW.xz = fwdR * nL.xz;
    vec3 vW = -rd;

    float isFront = smoothstep(0.48, 0.86, abs(nL.z));

    vec3 keyLight  = normalize(vec3(-0.32, 0.48, 0.82));
    vec3 fillLight = normalize(vec3( 0.48, -0.18, 0.74));
    vec3 hKey      = normalize(keyLight + vW);

    float diff1 = sat(dot(nW, keyLight));
    float diff2 = sat(dot(nW, fillLight));
    float spec  = pow(sat(dot(nW, hKey)), mix(44.0, 12.0, isFront));
    float fres  = pow(1.0 - sat(dot(nW, vW)), 2.8);

    vec3 frontBase   = vec3(0.82, 0.85, 0.80);
    vec3 prismBounce = mix(vec3(0.96, 0.82, 0.64), vec3(0.72, 0.88, 0.92), smoothstep(-0.36, 0.05, pos.x));
    prismBounce      = mix(prismBounce, vec3(0.84, 0.90, 0.72), smoothstep(0.08, 0.36, pos.x));
    vec3 frontCol    = frontBase * (0.78 + 0.20 * diff1 + 0.10 * diff2);
    frontCol         = mix(frontCol, frontCol * prismBounce * 1.10, 0.38);
    frontCol        += vec3(1.00, 0.99, 0.96) * spec * 0.18;

    vec3 sideCol = vec3(0.08, 0.09, 0.11) * (0.32 + 0.88 * diff1 + 0.36 * diff2)
                 + vec3(0.96, 0.98, 1.00) * spec * 1.25
                 + vec3(0.58, 0.64, 0.68) * fres * 0.48;

    vec3 col = mix(sideCol, frontCol, isFront);
    col *= 0.95 + 0.07 * smoothstep(-0.11, 0.11, pos.y);

    return vec4(col, 1.0);
}

// ───────────────────── Core Foreground Evaluator ─────────────────────

vec3 evalForeground(vec2 uvTop, float aspect, float t, vec3 bgCol) {
    vec2 p = vec2((uvTop.x - 0.5) * aspect, 0.5 - uvTop.y);
    float theta = (t - 2.7) * (PI / 5.0) * CN_SPIN_SPEED;

    vec3 col = bgCol + evalPrismRays(p, t, theta);

#if CN_SHOW_LOGO == 1
    vec4 logo = evalLogo3D(p, theta);
    col = mix(col, logo.rgb, logo.a);
#endif

    return col;
}

// ───────── 5. Authentic Analog VHS Signal Pipeline ─────────

vec3 evalVHSFrame(vec2 uvTop, float aspect, float t) {
    float vhs = sat(CN_VHS_STRENGTH);
    vec2 uv = uvTop;

    float fieldTick = floor(t * 24.0);
    float slowTick  = floor(t * 7.0);

    float introDark    = 1.0;
    float introDesat   = 0.0;
    float syncBarMask  = 0.0;
    float syncEdgeGlow = 0.0;
    float introRollAmt = 0.0;

#if CN_INTRO_GLITCH == 1
    if (t < 3.6) {
        if (t < 1.65) {
            float lineY   = fract(t * 0.38 + hash11(fieldTick * 7.3) * 0.10);
            float band    = smoothstep(0.016, 0.0, abs(uvTop.y - lineY));
            float flicker = step(0.32, hash11(fieldTick * 13.1)) * smoothstep(0.28, 1.50, t);
            float dash    = smoothstep(0.35, 0.72, vnoise(vec2(uvTop.x * 18.0 + fieldTick * 3.1, uvTop.y * 90.0)));
            vec3 tearCol  = mix(vec3(0.38, 0.22, 0.58), vec3(0.68, 0.76, 0.92), dash);
            return tearCol * band * flicker * (0.35 + 0.65 * dash);
        }

        introDark    = smoothstep(1.65, 2.25, t);
        introDesat   = 1.0 - smoothstep(2.45, 3.25, t);
        float phase  = sat((3.35 - t) / 1.70);
        introRollAmt = phase * phase;

        float rollOff  = introRollAmt * 1.65;
        uv.y           = fract(uv.y + rollOff);

        float barPos   = fract(1.0 - rollOff);
        float barDist  = abs(uvTop.y - barPos);
        barDist        = min(barDist, 1.0 - barDist);
        float barW     = 0.048 * smoothstep(0.0, 0.22, phase);
        syncBarMask    = 1.0 - smoothstep(barW * 0.78, barW * 1.12, barDist);

        float edgeDist = abs(barDist - barW * 0.96);
        syncEdgeGlow   = smoothstep(0.011, 0.0, edgeDist) * smoothstep(0.0, 0.20, phase);

        float rollWave = (vnoise(vec2(uvTop.y * 14.0, t * 18.0)) - 0.5) * 0.014 * introRollAmt;
        uv.x += rollWave;
    }
#endif

    float smoothTbc = (vnoise(vec2(uv.y * 16.0, t * 4.5)) - 0.5) * 0.0014 * vhs
                    + (vnoise(vec2(uv.y * 5.0,  t * 1.8)) - 0.5) * 0.0016 * vhs;

    float seamPos   = fract(t * 0.055 + 0.31);
    float seamDist  = abs(uv.y - seamPos);
    seamDist        = min(seamDist, 1.0 - seamDist);
    float seamBroad = exp(-(seamDist * seamDist) / 0.0045) * vhs;
    float seamSkew  = (vnoise(vec2(uv.y * 42.0, fieldTick * 1.7)) - 0.5) * 0.0055 * seamBroad;

    float burstCycle = fract(t * 0.238 + 0.19);
    float burstEnv   = smoothstep(0.0, 0.012, burstCycle) * (1.0 - smoothstep(0.025, 0.052, burstCycle));
    float burstY     = hash11(floor(t * 0.238 + 0.19) * 23.7);
    float burstMask  = exp(-pow((uv.y - burstY) * 7.5, 2.0)) * burstEnv * vhs;
    float burstSkew  = (vnoise(vec2(uv.y * 48.0, fieldTick * 3.3)) - 0.5) * 0.028 * burstMask;
    uv.y = fract(uv.y + (hash11(fieldTick * 5.7) - 0.5) * 0.0032 * burstEnv * vhs);

    float botEdge  = smoothstep(0.955, 0.998, uvTop.y);
    float topEdge  = smoothstep(0.026, 0.002, uvTop.y);
    float edgeWave = vnoise(vec2(uvTop.y * 90.0, fieldTick * 2.9)) - 0.42;
    float headSkew = (botEdge * (0.022 * edgeWave + 0.014 * botEdge)
                   +  topEdge * (0.008 * edgeWave)) * vhs;

    uv.x += smoothTbc + seamSkew + burstSkew + headSkew;

    vec2 pBase = vec2((uv.x - 0.5) * aspect, 0.5 - uv.y);
    vec3 bgCol = evalNebula(pBase, t) + evalStars(pBase, t);

    float dx = (0.0030 + introRollAmt * 0.0040 + burstMask * 0.0055) * vhs;
    float dySoft = (0.0014 + introRollAmt * 0.011) * vhs;

    vec3 col;
    if (vhs > 0.001) {
        vec3 c0  = evalForeground(uv, aspect, t, bgCol);
        vec3 cL1 = evalForeground(uv + vec2(-dx,        -dySoft), aspect, t, bgCol);
        vec3 cR1 = evalForeground(uv + vec2( dx,         dySoft), aspect, t, bgCol);
        vec3 cL2 = evalForeground(uv + vec2(-dx * 2.15,  dySoft * 0.8), aspect, t, bgCol);
        vec3 cR2 = evalForeground(uv + vec2( dx * 2.15, -dySoft * 0.8), aspect, t, bgCol);

        vec3 y0  = rgb2yiq(c0);
        vec3 yL1 = rgb2yiq(cL1);
        vec3 yR1 = rgb2yiq(cR1);
        vec3 yL2 = rgb2yiq(cL2);
        vec3 yR2 = rgb2yiq(cR2);

        float Y = y0.x * 0.46 + (yL1.x + yR1.x) * 0.21 + (yL2.x + yR2.x) * 0.06;
        float overshoot = clamp(((yL1.x * 0.65 + yL2.x * 0.35) - y0.x) * 0.52, 0.0, 0.28) * vhs;
        Y = max(Y - overshoot, 0.0);

        float lumaEdge = (yR1.x * 0.55 + yR2.x * 0.45) - (yL1.x * 0.55 + yL2.x * 0.45);
        float I = y0.y * 0.24 + yR1.y * 0.36 + yR2.y * 0.26 + yL1.y * 0.14 + lumaEdge * 0.22 * vhs;
        float Q = y0.z * 0.28 + yL1.z * 0.36 + yL2.z * 0.24 + yR1.z * 0.12 - lumaEdge * 0.09 * vhs;

        col = max(yiq2rgb(vec3(Y, I, Q)), vec3(0.0));
    } else {
        col = evalForeground(uv, aspect, t, bgCol);
    }

    if (introDesat > 0.001) {
        float lum = dot(col, vec3(0.299, 0.587, 0.114));
        vec3 dustyMono = vec3(lum) * vec3(1.03, 0.99, 0.90);
        col = mix(col, dustyMono, introDesat * 0.90);
    }
    if (syncBarMask > 0.001 || syncEdgeGlow > 0.001) {
        float dash = smoothstep(0.45, 0.85, vnoise(vec2(uvTop.x * 24.0 + fieldTick * 6.3, uvTop.y * 220.0)));
        vec3 edgeStreak = mix(vec3(0.35, 0.52, 0.82), vec3(0.88, 0.92, 0.98), dash) * syncEdgeGlow * (0.30 + 0.70 * dash);
        col = mix(col + edgeStreak * 0.65, vec3(0.008, 0.008, 0.010) + edgeStreak * 0.35, syncBarMask * 0.98);
    }
    col *= introDark;

    if (vhs > 0.001) {
        float dropRow = floor(uvTop.y * 240.0);

        float dropSeed  = hash12(vec2(dropRow, fieldTick * 1.73));
        float dropExist = step(0.991 - burstMask * 0.05, dropSeed);
        float dropStart = hash12(vec2(dropRow + 19.1, fieldTick * 2.11));
        float dropLen   = 0.025 + 0.11 * hash12(vec2(dropRow + 41.7, fieldTick * 3.07));
        float dropX     = smoothstep(dropStart, dropStart + 0.008, uvTop.x)
                        * (1.0 - smoothstep(dropStart + dropLen - 0.012, dropStart + dropLen, uvTop.x));
        col = mix(col, vec3(0.80, 0.78, 0.70), dropExist * dropX * 0.55 * vhs);

        col *= 1.0 + seamBroad * 0.09 * (vnoise(vec2(uvTop.y * 24.0, t * 3.0)) - 0.45);

        float edgeDash = smoothstep(0.55, 0.88, vnoise(vec2(uvTop.x * 32.0 + fieldTick * 7.3, dropRow * 1.5)));
        float edgeSnow = step(0.86, hash12(vec2(floor(uvTop.x * 180.0), dropRow + fieldTick * 19.3)));
        col += vec3(0.70, 0.66, 0.56) * (edgeDash * 0.45 + edgeSnow * 0.55) * (botEdge * 0.58 + topEdge * 0.22) * vhs;

        float vTickX   = floor(uvTop.x * 320.0);
        float vHash    = hash12(vec2(vTickX, slowTick));
        float vExist   = step(0.993, vHash);
        float vCenterY = mix(0.70, 0.92, hash12(vec2(vTickX + 9.3, slowTick + 2.7)));
        float vSpan    = smoothstep(0.065, 0.0, abs(uvTop.y - vCenterY));
        col += vec3(0.62, 0.58, 0.46) * vExist * vSpan * 0.30 * vhs;

        float leftEdge  = smoothstep(0.015, 0.002, uvTop.x);
        float rightEdge = smoothstep(0.985, 0.998, uvTop.x);
        float wear      = (leftEdge + rightEdge * 0.60) * (0.45 + 0.55 * vnoise(vec2(uvTop.y * 26.0, t * 3.5)));
        col += vec3(0.14, 0.12, 0.08) * wear * 0.48 * vhs;
        col *= 1.0 - (smoothstep(0.004, 0.0, uvTop.x) + smoothstep(0.996, 1.0, uvTop.x)) * 0.58 * vhs;

        float lumNow = dot(col, vec3(0.299, 0.587, 0.114));
        float shadowBoost = mix(1.30, 0.72, sat(lumNow * 1.5));
        vec2 gUv = uvTop * vec2(320.0, 180.0);
        float gL = (vnoise(gUv + vec2(fieldTick * 17.3, fieldTick * 9.1)) - 0.5);
        float gC = (vnoise(gUv * 0.45 + vec2(fieldTick * 11.7 + 41.0, fieldTick * 5.3)) - 0.5);
        col += vec3(gL + gC * 0.32, gL - gC * 0.12, gL - gC * 0.28)
             * (0.072 + introRollAmt * 0.06 + burstMask * 0.07) * shadowBoost * vhs;

        float scan = 0.962 + 0.038 * sin(uvTop.y * 260.0 * PI);
        col *= mix(1.0, scan, 0.55 * vhs);
    }

    vec2 vc = (uvTop - 0.5) * vec2(1.02, 1.0);
    float vig = 1.0 - smoothstep(0.40, 0.94, length(vc)) * 0.34;
    col *= vig;

    col = max(col, vec3(0.0));
    col = col / (1.0 + col * 0.15);
    col = pow(sat3(col), vec3(0.96, 0.97, 1.01));

    return col;
}

// ───────────────────────── main shader ─────────────────────────

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 res = max(iResolution.xy, vec2(1.0));
    vec2 uvScreen = fragCoord / res;
    // Ghostty Metal backend passes top-down fragCoord (y = 0 at top, 1 at bottom)
    vec2 uvTop = uvScreen;
    float aspect = res.x / res.y;
    float t = iTime;

    vec3 sceneCol = evalVHSFrame(uvTop, aspect, t);

    vec3 bg = sceneCol * CN_BRIGHTNESS;
    if (CN_DIM_TEXT > 0.001) {
        float maxC = max(bg.r, max(bg.g, bg.b));
        bg /= (1.0 + maxC * CN_DIM_TEXT);
    }
    if (CN_TOP_FADE > 0.001) {
        float topFade = smoothstep(0.0, CN_TOP_FADE, uvTop.y);
        bg = mix(iBackgroundColor, bg, topFade);
    }

    vec4 term = texture(iChannel0, uvScreen);
    vec3 termStraight = term.rgb / max(term.a, 0.001);
    float distPremul   = length(term.rgb - iBackgroundColor * term.a);
    float distStraight = length(termStraight - iBackgroundColor);
    float bgDiff       = min(distPremul, distStraight);
    float fgMask       = smoothstep(0.015, 0.14, bgDiff);

    vec3 finalRgb = mix(bg, termStraight, fgMask);
    fragColor = vec4(finalRgb, 1.0);
}
