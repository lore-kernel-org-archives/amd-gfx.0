Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E73D606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha1 header.s=fm1 header.b=CfACIY6q;
	dkim=permerror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha1 header.s=fm1 header.b=Nugb/St0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F28E10EC5D;
	Sat,  2 Jan 2027 10:51:40 +0000 (UTC)
Authentication-Results: gabe.freedesktop.org;
	dkim=permerror (0-bit key) header.d=cbannister.uk header.i=@cbannister.uk header.b="CfACIY6q";
	dkim=permerror (0-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="Nugb/St0";
	dkim-atps=neutral
X-Greylist: delayed 843 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 00:31:31 UTC
Received: from fhigh-a6-smtp.messagingengine.com
 (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB07310E8BE
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 00:31:31 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.phl.internal (Postfix) with ESMTP id E29AF14001EA
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 19:17:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Wed, 30 Dec 2026 19:17:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cbannister.uk;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to; s=fm1; t=1798676246; x=1798762646; bh=b0TJa9KrNO
 jv1EX/yng39poZqON2erjZuPag3/plxjI=; b=CfACIY6q0kp+Bqmh02pZs5th5e
 QcZBhaU/xmIawMlh2oKCkyzV0FTzG6g/KZvxHJkDUVIhZAIxUBRrEPNXbqbyfYyQ
 u8efk9UOLjkiuDng1VWXqT8wwzFdsAwgMILVhu49areiXukYzBoJDjxfPTpjraz3
 GNef04bdaSZQLE8TtVe5rgLcq7vpic/9ojU5z7Bet1zsZz4PDX66Vh+IvkS4lAf9
 v3J7KEDp1Yjv4MSMyqMHDWUEWM6anAvSNz4Y2/N7iJ2jQaeBP+gIq7ViVD8rLtZa
 clAMBWi4hQ+ig2ty7NkBaJnJhyG4whGX0pLYNICokF0CtT+dC5tgl2+yKicg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1798676246; x=1798762646; bh=b0TJa9KrNOjv1EX/yng39poZqON2erjZuPa
 g3/plxjI=; b=Nugb/St0jlg5hixVTtPfaStmrtOIfvKomTFs9m0+2saAgR1zsGs
 6S7SITpJ42xlJYIirhw6H2Hh9IhqcrQjItUDJpJNlBoEg7PfxndF57J5zMuobdqM
 03fpi8XKv7KjCPoEDSGr+8woDVtfPmDFdaS4MhcLg+fTUbDfGwCyl0p+Y8GTw7Uq
 dKm4EefKCcBJ8weNigU0j5iZqp+ZMtb1xDrw+9a0UXs2UK72NPKUN3hhf8snMenK
 Y7DVVnkOovfTj8zsLK24bszP1NahZMOLAf2+Ww0nana1X0F8cEiF5DwByF9LWos5
 Fl1LJAfzB26wndNFz7R9pUyGU5ZWdqwq6IQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=cbannister.uk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798676246; d=cbannister.uk;
 mf=PGtlcm5lbEBjYmFubmlzdGVyLnVrPg==;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==;
 s=fm1:rsa-sha256:Ohtj9XXAWq3VptX2C2Bn52Y6PBnb34ME/ZXIkQxX6mFyhgg
 bD8N8SLG+kUSHtWss0YKVJGpzOO4nd3H2UGtycVOIVa8lZcZNOorWGe9d7iWkJAp
 wNybXCLKg2FjrgjK+PFRlRc8kpcrL3iMinaAVyOKdHiokmymwHKf3dd3fcNo6B/n
 STmFowAsLqCaeZY6OHDXdD7Zh4NiqYxBvGA4pIUPQxUtKcjtDEQ3whjzKFmv48PD
 YjeXBvo4WB6Yzpl4vet5wyYDtkEKLsGJwObVjvqWgKV4WS9f/TtB680He7rAiUO4
 XIQ6VRI8rXS72lUmhIOFhA2wY6wHwyT3yo6Ip2g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=9;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:+3RmURwrCKqCScYKjSzKezceehSa0LSnh3BStUa+fMc=:Fu0ZSIdPPrABL23M3Vr5H2AFnAt3egjayIiZCw2n2Nc=;
X-ME-Sender: <xms:Fp81a8r1wjX_0tK35U_qv9T0SgtoaKTSuzFl9_sxfoQRn1ieWt_JkA>
 <xme:Fp81ax0-2Z4Z6VAuFh65uVC-f3VGbxonUJfiQbfHY6yF1PI1i90LQRnMZ-4H7PlCm
 4RSGBEqA8usJZXhIXbL2VS_ULHCpIV0WAR6M2vfUrcP9zm1kvq9e3g>
X-ME-Received: <xmr:Fp81az7rOvbEeBuTyVpnr2sDa4U7uFn0gE7sESlqVdfM2qrpI1WGv4GeV7HuKLNSqlljB_clo2bNRd9hXwSZo4UzIx4cmUzQgDlh>
X-ME-Proxy-Cause: dmFkZTF0fgdMhV3mbSKsKo6pXat7bmZrCRcnwcLdICB4YnP7qwGT3IxHJU44gtXr9JoneL
 fFQYCZNLQneeq2PVlXXmM7odpAnGldQceJQO7LiF1MpHPbwOHtQ2ZkuFc40+D/34TcaL5s
 LzgIjljFI+bm1Ea6vihpfVpBcOWRhRBYFlHH34DlGe8pDKd9ObgHYBQBae8dGDbR7lEwQS
 jOMTuS7yrdyILBK4QzksWVrbUpzurXOYtY8d2oK6bfu2k1y03uJCgcKnwPMnn+kAK45jUA
 UxTmMNMw1mhaS9UsTFv6sM7+5kmIbnhZuYtHsIBrZv6YU2GEMaBaBbSrk71aBMn+28Bej0
 hStfRndE8cCLkRWr2uEcKLQaQtlKAtOkpyV4KnT3K29eFDaZseL8etDNZHeA3/KGHlQ3E3
 SPJoD8cdOR4GN8Jea4xPTy/S6d8jyTxtEi823Y4gJLjsFIMvFHcvWm0YWPjXEWH45XNfX5
 UPPV0nQD4qHoIlHAMrw5fdMRq7+kcR/bq6hQyVXd1s4sn5O+c+qN+JNTMv1uVsKGMfDiGD
 ln2zT4nnCYjC/5rvcz7fXtzb1HTu4vsNiRw6Cb5NXTqlR8ky5VV4sbGXTwfHAt/CQcvQPt
 rDVwsVaUfjOeAp/kj90JIhp+NeLSa6fTym2DcPriQx9pb3xyRfqmNlm4znLg
X-ME-Proxy: <xmx:Fp81a9QW6S_3WLWx2YAEsDlyleaH2Ba3C3P3oqGXGNX49oBMKVdBWA>
 <xmx:Fp81a4Vt3-YV1Cc5GvjI2R1QBQCWd1Gwb9QpTNBPA5aG26MXKUgrEA>
 <xmx:Fp81ayG2rZz0zfwufulA0zG-NcugPtWuh6AzNs6_cDzNi9lXV6T8iQ>
 <xmx:Fp81a7cDA3cQ-2O-aOupozKLmfelOdWkZHOIp7cXE9yiIqU_I5iYzw>
 <xmx:Fp81ay7INNLpC2HV7uq5yhOEpnXcNbx4X8MiQLQqmnnZDtk5iat_Diux>
Feedback-ID: ic4a04a9c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 19:17:24 -0500 (EST)
From: Chris Bannister <kernel@cbannister.uk>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Fangzhi Zuo <Jerry.Zuo@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amd/display: Preserve HDMI FRL training success on the
 final retry
Date: Thu, 31 Dec 2026 00:17:22 +0000
Message-ID: <20261231001722.14127-1-kernel@cbannister.uk>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:36 +0000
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the HDMI link activates and the driver starts FRL training, the
link training can take longer if the display is powered off or asleep. If
training succeeds on the final attempt, that result is discarded and the
driver reports that FRL training failed.

On my 9070 XT connected to a Dell S2725QS, the display would not wake,
showed a black screen and did not respond to any of its buttons. I had
to reconnect the power cable to restore the display, which then worked
as expected.

With the default three retries,
hdmi_frl_perform_link_training_with_retries() allows four attempts.
It increments retry_count after each attempt and checks the limit
before examining the result. On the fourth attempt this overwrites
LINK_RESULT_SUCCESS with LINK_RESULT_FALLBACK.

On Linux 7.4, the first three attempts timed out waiting for FLT_READY. The
fourth passed, but the driver reported DC_FAIL_HDMI_FRL_LINK_TRAINING and
skipped enabling FRL output.

    FRL LINK TRAINING:  PASSED
    FRL LINK TRAINING: Retry count = 4 out of 3
    enabling link 3 failed: 19

Check the training result before consuming another retry so that
a successful final attempt enables FRL output. A final-attempt
LINK_RESULT_NO_TIMEOUT or LINK_RESULT_LOWER_LINKRATE is now also returned
to the caller instead of being replaced by LINK_RESULT_FALLBACK.

With this patch the display wakes on the fourth attempt and FRL output
is enabled.

Assisted-by: codex:gpt-6.3-astra
Fixes: cbb8e2044b9e ("drm/amd/display: Add DC link support for FRL")
Cc: stable@vger.kernel.org # 7.2+
Signed-off-by: Chris Bannister <kernel@cbannister.uk>
---
 .../display/dc/link/protocols/link_hdmi_frl.c | 44 +++++++++++--------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
index 235588174940..be04f51b67df 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
@@ -798,7 +798,6 @@ void hdmi_frl_cycle_link_on_no_timeout_rate_change(struct dc_link *link)
 enum link_result hdmi_frl_perform_link_training_with_retries(
 	struct dc_link *link)
 {
-	enum link_result status = LINK_RESULT_UNKNOWN;
 	unsigned int retry_count = 0;
 	unsigned int max_retries = 3;
 
@@ -808,27 +807,36 @@ enum link_result hdmi_frl_perform_link_training_with_retries(
 		max_retries = link->preferred_hdmi_frl_settings.max_retries;
 
 	/* FRL Link Training */
-	while (status != LINK_RESULT_FALLBACK) {
-		if (status == LINK_RESULT_SUCCESS || status == LINK_RESULT_NO_TIMEOUT) {
-			break;
-		} else if (status == LINK_RESULT_LOWER_LINKRATE) {
+	do {
+		enum link_result status;
+
+		if (retry_count > 0)
+			msleep(200);
+
+		status = hdmi_frl_perform_link_training(link->ddc,
+							&link->frl_link_settings);
+
+		switch (status) {
+		case LINK_RESULT_LOWER_LINKRATE:
 			FRL_INFO("FRL LINK TRAINING:  Sink requested lower link rate during link enable. \n");
-			break;
-		} else {
-			if (retry_count > 0)
-				msleep(200);
-			status = hdmi_frl_perform_link_training(link->ddc,
-					&link->frl_link_settings);
-		};
-		retry_count++;
-		FRL_INFO("FRL LINK TRAINING: Retry count = %u out of %u\n", retry_count, max_retries);
-		if (retry_count > max_retries) {
-			status = LINK_RESULT_FALLBACK;
+			return status;
+
+		case LINK_RESULT_SUCCESS:
+		case LINK_RESULT_NO_TIMEOUT:
+		case LINK_RESULT_FALLBACK:
+			return status;
+
+		case LINK_RESULT_TIMEOUT:
+		case LINK_RESULT_UNKNOWN:
 			break;
 		}
-	}
 
-	return status;
+		retry_count++;
+		FRL_INFO("FRL LINK TRAINING: Retry count = %u out of %u\n",
+			 retry_count, max_retries);
+	} while (retry_count <= max_retries);
+
+	return LINK_RESULT_FALLBACK;
 }
 
 enum link_result hdmi_frl_perform_link_training_with_fallback(

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

