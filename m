Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3117A606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWE9LGm8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A764F10ED63;
	Mon, 28 Dec 2026 08:26:47 +0000 (UTC)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D7DB10E0CE
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 13:25:29 +0000 (UTC)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so4586704c88.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 05:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798205128; cv=none;
 d=google.com; s=arc-20260327;
 b=KtWUQngyejMBxI2wf6w9r05YFc2NBsky7I3oXe0/zqwvY+q0xA0BtoehcQD7dHuGNv
 EECLQ5qJuu+MQl4GZ3Zri8qygcBulTnj0riJ6WuX9651W7Mk7L4xlE9Ehm2/YwjKCSne
 RWXy1ebW9ouW+3pDqHChSkRfgQVjP4RaW8eyv2AycA0lSI3M3eh1YYC+MPIVEoHDBz0f
 MQT24vs7FK+j4OrwELe9DLtearaccyvjibCC2nbXM8QTDLU0lY6V4pPBJ90/+LIyRqCl
 F9UFtqdteLXhjpxjofZ8AKth5CITm9cFpwwO/d8GFxhB7TsWiOH8nrskFymDc3Mjg0ka
 v5rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Pl73XhtXIIEtYvbjXdSrse5g7FWDWbrhtFZGGlfRZDs=;
 fh=jVCDUEZM8ukQASZadH7n//F/B/7mP99Iqc8YyRPmwms=;
 b=I3U+ZbHkdlrTpBItjmRPrA8Qgrp54fn6uzrZhVBGlXCqaJKRIeFYpU8BOM5YPpRl2O
 BlHq9EmBWHAlAh8VGE2/j6ZFBuJvIE2Rt+/6+UxABcQx9IrHxLg7vUqTnqOA3sXIcyHi
 QlHMbomCsNBOtJkkcFR05F0DjRELiZQgEQ+Ga8zCJGOv92eBU361wXzp5a5weHs9X0EN
 Mb353h0IQzpOZmJsAmR0NM9yc9FbFS4vS0ZhQ08IXV3H3BaUzlTbOXdvYsz2BE5yn8x5
 ZkPBS55xqtBlzuykdG9izgpt+yXMCCYA1wzkkBgHjVR8Hxp6nhW+06MeaeVbXsczIhuk
 tamw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798205128; x=1798809928; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Pl73XhtXIIEtYvbjXdSrse5g7FWDWbrhtFZGGlfRZDs=;
 b=rWE9LGm8yCsEz78R/HO1sJcZzIs5a27huWf0lzQgicT7vkBYKgwXvbgihAUTKrr2eA
 RXYB1Or52RZf31yPeZv4b5EW4ccItxipnrvsSnckdBYistTW61TFFGA1Nni1SqatoUwu
 pQ+WoeUvvZN6enuun7w7R/6cpBVcvz3kxP2TCLhgjeTpbv+GCp1tfakr+fdJhSzKMX0e
 5JlBZZOBHcFw1BWexO9duog7RVWp+GO8FjwCId1/+TYvmbAkuAcwafTiUovk2y/26TzX
 XUvuxJfZDQwOWq+6CCy6OgOF90QGdZT3fE/wIVXuEDkrf88oVc+X9QVPcmFdtESQhSkG
 TjfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798205128; x=1798809928;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Pl73XhtXIIEtYvbjXdSrse5g7FWDWbrhtFZGGlfRZDs=;
 b=W4XAgAmDQImwVpm+xUCY28HUfx0rGQRkoRi/9lCP8lRzcFj1kqqdmMmuZs5uD8S/oc
 OQU+Ii8dZoNL0yNa694vpxsYdPp4N1oC2W8UyTSYwqSWDfxEg2qGXbV6UtZj6qx0vxJD
 yzwaPnMX5RD61IrZqqW1r7Ahq3/wXqIcoqymzK0kKb8owDTVSxn2MLtQl7xAsXDP2KG/
 R9mDK+pwECTxJRCm4QDB7+CEL3t7MQ2/YlBTgEGBJafpV9RNz7jFvNYNyNUC4H7dFj2C
 85yhkZX5iT2txEJzzoiBJ6ye6yTOIHeSOunwXdh+F1808vUZccdcRJgBIRmERcSogivd
 +ZTg==
X-Forwarded-Encrypted: i=1;
 AL+hErEKJyyvWW/WOeNprHkyaH6n5VSkPyylLeF2zRJpb43b5trZez8fFSwIKM80N8MpfYMDo56OBCWB@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGmFifMBQdNDANzgm8rRrg1PLn+L1mMDGbyzYNRwYsag3QY1x5Z
 gNGMLXr89wHDRYa8NuGrV7ML/nwDZTHzDCAIbOXt4Gz4k8C2zncwKQczcpaljJMMS7TBpozso+M
 bdTi6EPACPrIcnsZjI27S/c5iN/f5vYQ=
X-Gm-Gg: AZFdTZepn9HRYzYquLGpHydO1XJYu+2HwwZRxxKPj7mIr1JE9LmRhJxSQf6zayIuQfy
 lfvvSimYYj7/xdR+HzjBojjU6fZXSwCr2vP/W3tfGzgHsp9iF8qdtTIXiS5LCjh4FTH+e10k+kA
 G+sy8HAa0kAWJZuiuiReWTwmlH1AnirACIIQpLV66bqDGQNkByLJVOld2nu1POli3E3u+IkIMl1
 wQrHSrHch5rzylfK3kRlXYnItbU/fCufaBL5HeIRxamiJkyy5674UwcbTn3LMyj/+nXqnvDxScj
 M/vGEDiKk6Q+qvNvccEc3wTq8mTODPJnEnwzpeW2l/Q2MbmAMpSauVgyylGYaaJ2BWbPxLERDnu
 Gi+g0MTNCxl1F7nfDfaNCgfw7oMAFV3eu1cLXMwI2Ruo90AdDEhQpG5kC11cyabCCUysMdu8pWQ
 +q2GtM7yIwdsYM9sQ=
X-Received: by 2002:a05:7023:c9d9:10b0:1b6:bd6:2e84 with SMTP id
 a92af1059eb24-1c9b8c2a7bdmr10960399c88.13.1798205128107; Fri, 25 Dec 2026
 05:25:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gunnar Peiter Batschauer <gunnarpb@gmail.com>
Date: Fri, 25 Dec 2026 10:24:52 -0300
X-Gm-Features: Aa3M54pxX1jBYgD9x3NAXDTTxdEDV1VtYEPVIrOo86NtDIPUnljDla5klvGlUvo
Message-ID: <CAOK7n1Xs+VPROawCsbq-NL_HhRJK8uCFPceDz8BCK_FycydWXQ@mail.gmail.com>
Subject: Please apply d19964f7f912 ("drm/amd/display: reject invalid per-mode
 FreeSync timing") to 7.4.y and 7.3.y
To: stable@vger.kernel.org
Cc: angzhi Zuo <jerry.zuo@amd.com>, Roman Li <roman.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Sasha Levin <sashal@kernel.org>, 
 amd-gfx@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000e4ec00066375416c"
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000e4ec00066375416c
Content-Type: text/plain; charset="UTF-8"

Hi,

Please consider this mainline commit for 7.4.y and 7.3.y:

  d19964f7f9128c3df499c8ce603991ee23163468
  ("drm/amd/display: reject invalid per-mode FreeSync timing")

It fixes a regression from e4dca268eea6 ("drm/amd/display: Restore
FreeSync VCP code check for HDMI/PCON sinks"), which is in v7.4 and was
backported to 7.3.y as 69c40b908412 (first released in 7.3.6). The fix
has a Fixes: tag for that commit, but it is not in 7.3.11.

The regression: FreeSync/VRR is no longer available on HDMI displays
whose EDID has no FreeSync VCP code. My TV (Samsung QN90C, AMD VSDB
version 2, 48-144 Hz) is affected on an RX 5600 XT (Navi 10) over native
HDMI.

HDMI connector vrr_capable property on the same system:

  6.18.68 (CachyOS LTS)              1
  7.3.10  (Arch)                     0
  7.4     (kernel.org, unpatched)    0
  7.4     + d19964f7f912             1

The commit applies to v7.4 and v7.3.11 with offsets and some fuzz in
amdgpu_dm_freesync.c. I compiled and tested it on 7.4 only. With it, VRR
turns on in a fullscreen game and the refresh rate varies again (60 to
75 Hz measured from the vblank counter, in a 144 Hz mode).

More details: https://github.com/CachyOS/linux-cachyos/issues/1267

Thanks,
Gunnar Peiter Batschauer

--000000000000e4ec00066375416c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,<br><br>Please consider this mainline commit for 7=
.4.y and 7.3.y:<br><br>=C2=A0 d19964f7f9128c3df499c8ce603991ee23163468<br>=
=C2=A0 (&quot;drm/amd/display: reject invalid per-mode FreeSync timing&quot=
;)<br><br>It fixes a regression from e4dca268eea6 (&quot;drm/amd/display: R=
estore<br>FreeSync VCP code check for HDMI/PCON sinks&quot;), which is in v=
7.4 and was<br>backported to 7.3.y as 69c40b908412 (first released in 7.3.6=
). The fix<br>has a Fixes: tag for that commit, but it is not in 7.3.11.<br=
><br>The regression: FreeSync/VRR is no longer available on HDMI displays<b=
r>whose EDID has no FreeSync VCP code. My TV (Samsung QN90C, AMD VSDB<br>ve=
rsion 2, 48-144 Hz) is affected on an RX 5600 XT (Navi 10) over native<br>H=
DMI.<br><br>HDMI connector vrr_capable property on the same system:<br><br>=
=C2=A0 6.18.68 (CachyOS LTS) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A01<br>=C2=A0 7.3.10 =C2=A0(Arch) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0<br>=C2=A0 7.4 =C2=A0 =C2=A0 (<a href=3D"h=
ttp://kernel.org">kernel.org</a>, unpatched) =C2=A0 =C2=A00<br>=C2=A0 7.4 =
=C2=A0 =C2=A0 + d19964f7f912 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 1<br=
><br>The commit applies to v7.4 and v7.3.11 with offsets and some fuzz in<b=
r>amdgpu_dm_freesync.c. I compiled and tested it on 7.4 only. With it, VRR<=
br>turns on in a fullscreen game and the refresh rate varies again (60 to<b=
r>75 Hz measured from the vblank counter, in a 144 Hz mode).<br><br>More de=
tails: <a href=3D"https://github.com/CachyOS/linux-cachyos/issues/1267">htt=
ps://github.com/CachyOS/linux-cachyos/issues/1267</a><br><br>Thanks,<br>Gun=
nar Peiter Batschauer</div></div>

--000000000000e4ec00066375416c--
