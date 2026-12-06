Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4FE606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xahZEB+1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3339D10E053;
	Mon,  7 Dec 2026 04:11:48 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AC5E10E029
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 04:12:01 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b4c2da74c0so11265917b3.1
 for <amd-gfx@lists.freedesktop.org>; Sat, 05 Dec 2026 20:12:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796530320; cv=none;
 d=google.com; s=arc-20260327;
 b=CcyVs2jojgnPL8JqwBbCN5nnJSBr+eSKXys6ipxSmOel8uyqZn5j8XPvcwDCm3A0sR
 8TzYEbkiBp7DSFLy/UEfzWaKK8FmC3TP7eeTvmuEOzDwjJ6BMvhX1jjQ1k+L6ooVR8+2
 0MRN21ZGizr+z4secrmRg3hpZCC8sNxc8cQ+ztvCTjT1/tqhdI7PtdVfo/3ZsVkFOjB0
 Tl/bS7HO2A3lV6W+A/rpB3kIu9l4/8QfA+d0ojbfm44lfjZBag90u32yeLIrjlF+Tuw1
 4upPyJiFG1tCe5Vwdyy75KZZAD2pbKXa/iszEsZKvd7sHG/QH6zjiKW94cxwANu7D9bc
 8kVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=l2ze7SyGW38YpaqX9U2adZuiSX/lMAA/5PqML/9W3K4=;
 fh=P+ywZAJShzB9RXrIDHLSH65ms08kKazySdE4rpQAbz0=;
 b=Mxi/hRrECEdLJNC+AV96TiT4/MN70ys/t3V+xKmeUIK2fIKHYQAC4DTWVum7jq/xZR
 mCfdJn7fF6T2R/usDOocKc6dWHl/fqhZ4taNxAiW0lrLp9NVsrsIcct30IsyJUrboUND
 cuqIBX97P4t6zNG5HNUjrUa5S0LlE7HuP0ZDel0HC/BPxDRBacfqGDyu0ez6Wsx1KKc8
 GXCPznPUdrHK2MByO2nmTpyHmkHVryMC9x+F8kBVG2GnldJfkaXb8+aP+Qu9WHbJj2rg
 dvI96qT7eDPYPmu6EOnuEdRvD4/dMIsOPxS6HupP6989Xbrys5k0mBX9qFMiaG9W0ovZ
 XX/w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796530320; x=1797135120; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l2ze7SyGW38YpaqX9U2adZuiSX/lMAA/5PqML/9W3K4=;
 b=xahZEB+15OQwCKM1a0FZj/nit6sNbKpB6YjRGD5Fhu7bhxhvQxRqylHEyl1qVTXUhn
 RIPN0NqRuCVp64ExrbBUwpMqCkp1+sxrRHlMJs2QiLhYExskWoMXQaO9MIs+ZDZiJcIF
 9ZaxoB5RTBrKbNOiR8vZkcsnColUu+K5ebVik9+x9h8+V+fhs72VFSHRN71R6iBcXztg
 aO1VjhCaKVXPSYjzKCd3PJncPrXE1qvlBGepNBWaDsC4vyGyMcbUIi0gafMmwVEqSn5s
 smnKHlPM6dgU3J9vXacM6NPc9b/7lNc7vwf8+AiEyTmL25ssihG8J72Bmofid1cO5gFj
 amWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796530320; x=1797135120;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=l2ze7SyGW38YpaqX9U2adZuiSX/lMAA/5PqML/9W3K4=;
 b=0cWF+E38T3C9Qj6iHHqz/R5MVvay4JyVT89zTBFns4Ifb4r9DwlyBn0QY+JwjMQWFI
 O9/qrQxmmEUQg+j/6UQzTe+udhTeywdzZSjdPXp4X+lUQx8TxwohtOtMT9fKCuotsIc4
 OiC2BSR50BO/dgkH7Z3d2EPS8QXVW9hS7YssPWY32nQRUVvH+uAWkHwh5Kzg19vqiNux
 spCDelRgCf53pZqAdfjJnBNw08qM4M0Wl+KTQZolqSQseK1q/f8sB3+ErBtCja4fCWJZ
 5/Yztk1n7lc+RodEtFa89qW9101pRkuv+0+gLY6BVDMrncKBZ3Q5aphoOc1QHJd8sLQx
 npGw==
X-Gm-Message-State: AB4q+uFL8lpEzKB17xjripY66ZsgIzZ3+fbZ13Wp+JURdjXIjQorSMkW
 dUOUPIZACihjA6GVO1kJzq+YdaguAHyFblL7DrAYmOV7CAH59ZgQMuk8DcQEUdVnIflanwtteee
 /q4osUJHMO4OrIGBOeDUE7C0m+wQSOoAPqfHD
X-Gm-Gg: AZFdTZcbmpUJC9y8XCdD/Y4mXFB2QUMmQQXapCW/k+zuYdEnnnd8nMKWZmsFHduCPTc
 OvWA+fCcyoNyExPDIXN3Ssl4eubkm54b5ihjaedDMrmhPLX/linuG3jaDCIInnV8h89ddA5TOT4
 3uVL4jzGBEM6P2cQ5rZCUdaIAaguep0jXaJgW88I10MAgjiOee4451MmluHvuyly6VZmwZ4qoVv
 7U5cqOWPcDcQIk+vo+cYCT0w4dTVx1tgcRB/bWnwZg0Yva21F4cZop55ALqPYzs/pMW+z+saZFj
 EdRXnfW3n7MG0DY2vc902xADbUT9f8ExdTeJi5BF92j6ZbkK+/eCaDRg/xcpqVjqYTynhY3fwTG
 ogBh7N2JGTU8+qgJIHrchg+4l/i91Xh8+oemdF6C4s2848U+ah+KCikddDsIvcdGyfIgFkTzRpd
 7HawqyzS/T29xDx/m8TYES/rf2N3kktMy2wciju7j7nnWd8Eym1uOUVx+1R9YgtGyJs/Kvwuvtb
 B0g+Sm97qSvwc3JWJ0f5e3tqiSTGNstnFAVSD2I2+rZnTVX7jrNJroKRUl1QgBCfp4=
X-Received: by 2002:a05:690c:692:b0:8b4:e9d0:71ed with SMTP id
 00721157ae682-8b660db4097mr24436837b3.60.1796530319938; Sat, 05 Dec 2026
 20:11:59 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 23:11:59 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jerrick Lewis <jerrick.anthony.lewis@gmail.com>
Date: Sat, 5 Dec 2026 23:11:59 -0500
X-Gm-Features: Aa3M54oGyLxRDNk_lbeDsXxdSDy2WeQURLnShgpIsfHjO_pZ-FmeZp_gspZoCZI
Message-ID: <CAD6qoFkztP_ejT4JwHtzphqsL2MgSyHFj6M4f=ANBoCXn4efDA@mail.gmail.com>
Subject: Status of "[PATCH v4 11/27] drm/amd/display: Add CH7218 PCON ID"
To: amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, alexander.deucher@amd.com
Content-Type: multipart/alternative; boundary="0000000000008c5a870661ef4f6d"
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000008c5a870661ef4f6d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I would like to ask about the status of one patch from Tomasz Paku=C5=82a's
series "drm/amd: VRR fixes, HDMI Gaming Features" (v4, 2026-02-17):

[PATCH v4 11/27] drm/amd/display: Add CH7218 PCON ID

It adds the Chrontel CH7218 (DPCD branch OUI 2B:02:F0, used in the
Ugreen DP -> HDMI 2.1 adapter) to the FreeSync PCON whitelist and
carries Harry's Reviewed-by. As of v7.4-rc5 the ID is still not in
dm_freesync_pcon_whitelist[], so this adapter has no VRR on mainline.

Could this patch be taken on its own, separately from the rest of the
series? It is two lines and does not depend on the other patches. It
needs a trivial rebase onto the whitelist array that replaced the
switch statement; I can send the rebased patch (keeping Tomasz as
author) if that helps.

Test data point: RX 9070 XT -> Ugreen CH7218 (firmware 07.00.54) ->
Hisense 75U7SG, VRR working at 3840x2160@120 with DSC on 7.3.7
(CachyOS) with the equivalent whitelist change applied.

One caveat from that test: on 7.3 the whitelist entry alone was not
enough for this TV, because parse_hdmi_amd_vsdb() stopped at the first
CTA extension block and this TV has its AMD VSDB in the second one. I
have not tested mainline, where the AMD VSDB now comes from
display_info.amd_vsdb.

Tracker: drm/amd issue #4773 on the freedesktop GitLab.

Thanks,
Jerrick Lewis

--0000000000008c5a870661ef4f6d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>I would like to ask about the stat=
us of one patch from Tomasz Paku=C5=82a&#39;s<br>series &quot;drm/amd: VRR =
fixes, HDMI Gaming Features&quot; (v4, 2026-02-17):<br><br>  [PATCH v4 11/2=
7] drm/amd/display: Add CH7218 PCON ID<br><br>It adds the Chrontel CH7218 (=
DPCD branch OUI 2B:02:F0, used in the<br>Ugreen DP -&gt; HDMI 2.1 adapter) =
to the FreeSync PCON whitelist and<br>carries Harry&#39;s Reviewed-by. As o=
f v7.4-rc5 the ID is still not in<br>dm_freesync_pcon_whitelist[], so this =
adapter has no VRR on mainline.<br><br>Could this patch be taken on its own=
, separately from the rest of the<br>series? It is two lines and does not d=
epend on the other patches. It<br>needs a trivial rebase onto the whitelist=
 array that replaced the<br>switch statement; I can send the rebased patch =
(keeping Tomasz as<br>author) if that helps.<br><br>Test data point: RX 907=
0 XT -&gt; Ugreen CH7218 (firmware 07.00.54) -&gt;<br>Hisense 75U7SG, VRR w=
orking at 3840x2160@120 with DSC on 7.3.7<br>(CachyOS) with the equivalent =
whitelist change applied.<br><br>One caveat from that test: on 7.3 the whit=
elist entry alone was not<br>enough for this TV, because parse_hdmi_amd_vsd=
b() stopped at the first<br>CTA extension block and this TV has its AMD VSD=
B in the second one. I<br>have not tested mainline, where the AMD VSDB now =
comes from<br>display_info.amd_vsdb.<br><br>Tracker: drm/amd issue #4773 on=
 the freedesktop GitLab.<br><br>Thanks,<br>Jerrick Lewis<br></div></body></=
html>

--0000000000008c5a870661ef4f6d--
