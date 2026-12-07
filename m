Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D187606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 19:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=IodW0DdT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yPSOSnHM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02F5610F638;
	Mon,  7 Dec 2026 19:27:53 +0000 (UTC)
X-Greylist: delayed 491 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 19:27:41 UTC
Received: from fout-a2-smtp.messagingengine.com
 (fout-a2-smtp.messagingengine.com [103.168.172.145])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D9BC10F638
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 19:27:41 +0000 (UTC)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfout.phl.internal (Postfix) with ESMTP id 02F3BEC022E
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 14:19:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 14:19:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
 cc:cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to; s=fm1; t=1796671169; x=1796757569; bh=oXfHY/guxD/zuVOvGcUgW
 MAx/EN8Ik28El8FdfazHrM=; b=IodW0DdTXjdtxFGKjIld1Uy/cKDoPikXSWbNI
 NKZR1e97EW55tSsIf1GO26doYeDOnex8OAzDdCB2jr2A9xO1T/iiWOLbWre834vq
 XSARaBrMEPN2Qa+CtdfyM6BrXm4aIk68CBr4y27XaO+OF87Ey2Ouq6k1IXOYwwL9
 vobrAtjuCdrvLmLCKPzsDktBoR6zGTrDmIuiDuy3wqvx1UB/iaVKD6FN0j/4/ChA
 BVGhLL49gKRQ541rzz5POYzk6rVTigQj/5khIkqJ1IiSrLcFJQf/dIauXWqkE0LK
 tkDaAOXbp/dZjqPZKdHV5364ud+oSGqIUVDQJRUZxhiQNi31g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1796671169; x=1796757569; bh=oXfHY/guxD/zuVOvGcUgWMAx/EN8Ik28El8
 FdfazHrM=; b=yPSOSnHMnuNhHoj3bUpVqDXlinekEG5gEmA5F5EhLv6fyro14l1
 3MOfgS25BuEBdPrH6ybORfB5Aul69BP7KK1UIkohHmZdNlbPwKBwAp1RZRza2Oqa
 K5m2smycn/8mggj6LzSJUiIOhZu9regaQtJ2iovAsCudJl9nGlcYQaB/tEC25/ro
 b8kWEGXV1KQOngsEhbTL5a5PaFZ/TAz7KH1i28JzdPsxScw3ci0AY+ZV5/cPxDoU
 7au6fCbF0tMAjkabo2oTnFtgGxJF8VW3+rIrqmAvZokw9DW0RH44PrXaIUyrVZxc
 nMdgFEuOAunbrNvxkW0OJxhW6RRhDf4nxfg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796671169; d=fastmail.com;
 mf=PGJhcmFudEBmYXN0bWFpbC5jb20+;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==;
 s=fm1:rsa-sha256:bnGR91aYYpJ42cgKyTP9RxGkLmvhztaFP9TuTSgrvpe/y6+
 bCEyZ/pEDEnHvltLFDJh0LTGsXmuQnWscwmM0bCkQbrAxz2FzOq8UBLfPQy4YCCn
 2VeyTBfijyHSQLGueHMEwBVgIOZgA+kzELgpUTkCdPNnXnD+gyIFAsbPHJJBtsh7
 b+NpbmIi1wnw8tZiCDLhT/Enb4I+nmsOv8BvVG5TlNPlPaXnSRsWYGd8ZMEW9dxV
 /6z0DDXrmQIXR9Yk5fc4eR1kNd6bTHLLLXKAA51/PxG1Gh2T6d0hAWZx5n17Hy07
 C6Ua72GEo1cmcAeiaSzZK/4hdIYcBHfXnOTQOaA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=9;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:I8Ikk6SvitGNicKXCqVXDLCYMG1g+OKZWI7VXr2XE50=:JCnGLu+QiEwbPggbRW8PZeEeCOSnYW2oE+cuVjjtqME=;
X-ME-Sender: <xms:wQYXayO1AzztYqSJ1kLkiqaqWIDbIoq4Z1ngAzar7uDW0RF_awCP0w>
 <xme:wQYXa_MXDptgRfxuUWtmlV4sGjwBwLeF530FuYEQQvH2Xgz1dvm6IL2b4SyWuEq86
 XxoMD8jIOPnn-jrKEUvOPC21ZfFw30uO-g1yMyfK0HxmXVQXek6Cq3B>
X-ME-Received: <xmr:wQYXaynI1nNqux2OMqiCjwZTmRWNrxz5bPgVRvl9laEVoV2rUrNy73c>
X-ME-Proxy-Cause: dmFkZTFsmmFERqwydoFKDnadamuZp7VQfRpvxM+x85MlFICvp6TNnwuc+ZTMNbYa/21DJA
 Pf4GyBpd+p/jhFcIoruQDnD/x/rdceQrTNd/SwjyJ+oKrmqu2jx3qUpMB0Vh1XXAh5HBWv
 w9ItXS1HyMCzHysVnI7Mukn0tnD9Mu2RhBrWLrYJndiF6TplvIUtPN/a1F2EnhoCOUleT9
 LULoaAa/W03PCcrR8Nfu0mS5k5qtSdiyIRjYgfy87iKWO5EnHZKVgiKjlyFk2GpS1ow2fj
 6Gj0XkUT4i6UPYOhr9W3uBxDSlHIFiEhvC74Asnk9oau86KCHCld8itRaYOFe5w9LegqMk
 3aAFfSk/0+LZEhn8jmdbZfkRR0FtZ3sUCSHijgO4imSj7wLRiebo9Fni7PbstLdH6uvrom
 ACddLd8KEswUVvMGNWUanFQhi/xBHEgi0ei+0K8zlWG22o1YApCWj0Ta6jizWKNX4mdjTL
 ax/loNAUmekwn5zG3a6p0J11iDVwlGRs3IdvwJqK1H8VWwC1P85dg+K4TZMOL0t56SnDa6
 R3xcMYd5rutBz5WMlVqerlAMUsfuDvfilRyhAKyZzKgKCczUx+k573WMLu6wfO3LvBdVSN
 FXHrbbyLf1Fn//N+pEI7N1UY2qTie9gHzfjov4KOOUXkn3vI5tOxltedaXSg
X-ME-Proxy: <xmx:wQYXa1vi-FSvkMPBXJlksMDD2My0uHLJ2hu7qftBxCPM46Dme4Uvcw>
 <xmx:wQYXa9o9BS9M2UNhM-5l_AKpkauWdUkkWAehO5afFAgiW4JnzHq5Eg>
 <xmx:wQYXa7ec9oi-Js0bBMyk_0OeG66LhaPu5Q5aYqEPgzjyPhoXh27bSg>
 <xmx:wQYXa1ld0tSt1mQEZeB3ZbAAintWRFbYGzLKF2G-2vPinMmGwlA__g>
 <xmx:wQYXayRnfvaKD5o7TwrK-V-yDyRfMUqXogZDzm7XR2zZ1v6zLRrx3hPT>
Feedback-ID: i9dce4b48:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 14:19:27 -0500 (EST)
From: Baran Tuna <barant@fastmail.com>
To: Austin Zheng <austin.zheng@amd.com>, Jun Lei <jun.lei@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amd/display: Report USR retraining support correctly in
 DML2
Date: Mon,  7 Dec 2026 22:19:23 +0300
Message-ID: <407032eaa3e64e86a518eaa1c5b6b0b6c474e8e6.1796670858.git.barant@fastmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dml_print_mode_support() tests the address of USRRetrainingSupport[j].
The address is always non-NULL, so the diagnostic reports "Supported"
even when USR retraining is required and the support flag is clear.

Read the flag directly, as the mode validation code already does, so
the diagnostic reports "NOT Supported" in that case.

Found by Coccinelle using scripts/coccinelle/misc/test_addr.cocci.

Signed-off-by: Baran Tuna <barant@fastmail.com>
---
 drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c b/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
index a8519f547dce..74cb65687a50 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
@@ -412,7 +412,7 @@ void dml_print_mode_support(struct display_mode_lib_st *mode_lib, dml_uint_t j)
 	dml_print("DML: MODE SUPPORT:     Host VM or Immediate Flip Supported        : %s\n", ((mode_lib->ms.cache_display_cfg.plane.HostVMEnable == false && !mode_lib->scratch.dml_core_mode_support_locals.ImmediateFlipRequiredFinal) || mode_lib->ms.support.ImmediateFlipSupportedForState[j]) ? "Supported" : "NOT Supported");
 	dml_print("DML: MODE SUPPORT:     dram clock change support                  : %s\n", mode_lib->scratch.dml_core_mode_support_locals.dram_clock_change_support == true ? "Supported" : "NOT Supported");
 	dml_print("DML: MODE SUPPORT:     f_clock change support                     : %s\n", mode_lib->scratch.dml_core_mode_support_locals.f_clock_change_support == true ? "Supported" : "NOT Supported");
-	dml_print("DML: MODE SUPPORT:     USR Retraining Support                     : %s\n", (!mode_lib->ms.policy.USRRetrainingRequiredFinal || &mode_lib->ms.support.USRRetrainingSupport[j]) ? "Supported" : "NOT Supported");
+	dml_print("DML: MODE SUPPORT:     USR Retraining Support                     : %s\n", (!mode_lib->ms.policy.USRRetrainingRequiredFinal || mode_lib->ms.support.USRRetrainingSupport[j]) ? "Supported" : "NOT Supported");
 	dml_print("DML: MODE SUPPORT: ===============================================\n");
 }
 

base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
-- 
2.56.1

