Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4900606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 13:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=Eg7vGLG4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MMKOo9Xe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0300410E298;
	Fri, 25 Dec 2026 13:56:42 +0000 (UTC)
Received: from fout-b4-smtp.messagingengine.com
 (fout-b4-smtp.messagingengine.com [202.12.124.147])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4CB210E5E1
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 13:56:30 +0000 (UTC)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfout.stl.internal (Postfix) with ESMTP id 8761B1D00161
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 08:56:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-05.internal (MEProxy); Fri, 25 Dec 2026 08:56:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
 cc:cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to; s=fm1; t=1798206987; x=1798293387; bh=xQomWIM5EJEQeBiUUgaMP
 /gBdwtD8frOl13Yb745v8I=; b=Eg7vGLG4EJ2r0rAZle8Z3dt5yizu/fX2SEqta
 nnCI5nis8NsIH31yrrIaodDa4WD5SSXC+Xiy3SaGaMmOYBrULuGSop3xX2AKwdkp
 Fi+/xLTf8DKeRydKi4WMXyQxexkKvpAqKCIT7snf/c0RJKE1I5iLyNcNObU8mLsx
 QuuW0gzsfghBzWDtFonFqlrFib24o8PdWNlQl1S5hgCah8TSndemFa5gs7QUDkB0
 f3DJfwmsN84YCr28wYqPPg6vneLqH2fOGoWMa/kGVbvJ+fGer2SwTZuvDpTBZMd4
 gJ+npQx+cA6pwQ3y7P60dKA6rlk2oVtAHyv+SJqMVJ7UcsxLg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1798206987; x=1798293387; bh=xQomWIM5EJEQeBiUUgaMP/gBdwtD8frOl13
 Yb745v8I=; b=MMKOo9XeFTdc5HsEnL+RlZ+dZhl07Tqo71hSkcbfJVEnidqHTE2
 k7tGsCuo2XxQ8Wk07FVoqWX8gUtTWbJzMGkGW5eaoI33YZ6rVhLf+yL8V1y4VR3E
 u/Wlx21L9dMAkBSXnBQPITbLo5eWUJ1fKJ/0fMRGpC+FXAhEFMlo6U3EwNzsozcj
 U+N3voZJl6gcqo2p3rVHE0zGLho8a53WfJuysOFuEx1kSvtKJxCmrJT+clxF/Gk+
 ov/9oh4K4Zzn3Vr51C9WwpK+Sd0N0sszCkHfS8kgm2Cj2037zwrssZX0cJdXjkug
 9pvia718NlfM0esaPjscc6/yvH87JQ/5Cug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798206987; d=fastmail.com;
 mf=PGJhcmFudEBmYXN0bWFpbC5jb20+;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==;
 s=fm1:rsa-sha256:GEZpHLM/HVlYSqwCV5+DiAuTOwQFwgIB3cmGDlrPRsF9Qfs
 LtOjlytT8cZ4IINx0AXS4Wcudt47q/LaGKbjEEQJbhj1oOwh3ERyhgZi5avHnFzi
 l7czd2Ji7SlpiaD4Qc0Gv4mmgw2VrggOy4meJofLfcrhWIf3apI+Pwz0s1/p56C+
 4ep/uAdvUdC+Mfzb2FWO4bCH2FRUMslzc8RNe6VO492ZSs5ZNgV3FOCfhdBo1WT9
 tXWskICTT8vnvmVb3CbZJg013vyyJFyAWfH6yK0xsy40Xq5R/iuXs6L7dKyUgOKt
 nrRPsd10CVxzOhYIQhVMu2emKiPDR+wKeFp7iGw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=9;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:yN+1ewtdGhuINcVodhiD8XKPHyqm5E72bhoSIcUxDEA=:abuY8qTrPVZ1oDFjuLlNLzM0vy/cu8oHuD87vCm1hmQ=;
X-ME-Sender: <xms:CnYua-ZrsGSxgA5gg258esh-dr-tUS0uLQJqR2AjjTxR4nMJGrgh6w>
 <xme:CnYua340hLES-xuwq3K7gcu9SCd-TvSwU-fD-1dltV8j25_Zm12COncIiq71fx95Q
 YRn87ez_Y_86ruWuDga67c2ORz6KBl0ZIoSCeGIkEESMGSIr9D9ojoH>
X-ME-Received: <xmr:CnYua2-YhZ0GX-gSV7rvVxQUN8D8i8Hu2GFgZjBJKxf0PxF_z-4KMeg>
X-ME-Proxy-Cause: dmFkZTF4gi2DFbl8HbPLewebN5aFy9wZ/LlAUhW7UA4ghJOS+b6NUwU+RwccgTe1wqB3Nr
 Rfhj1dU5bYkHNh5myFOK/sKGcTHBwWLZzP9WB4bPsCq7f67Ql5gTS2NW+gXOPIYPxqxuOe
 Pwpdtyn+5RKZvHtdnAKHNrTdLgV9rHQK83zEdioYFOlyYY969ioSmWHeLRWrhHbscxYwOK
 CKAeMQVgmpl9a5aMTjqNyd9Z3FECtKo9p+QQew6uPO5Bxa3PhZCyi+xDAn7/+BkCbGUihk
 8odWrqEow8ql3rBczsk+0dxmHi5SdbwehWfZcEHovn5ezktKzGq6WfWozQ1+ziZVWqwYGo
 wmy0VFFkzoqYpLktW82y/dvieAlEBL6adW6p/5thssUnpmVnWGzNXl5wKtnQe0qoA+SZSI
 srEubsarEqNkUhZwHnWMDP7bd0isnmEzLP1nEb9BXuHNLo1v884nVeWBM1L88cDxREPGm6
 HzbS1/9WiXs8S5+GE3VpdtVOXg363Zdw49Zp+ztn8Ktvx4DmgyQ43RykrRJXv31uSsJLJG
 /xll/d7Qw+uYTxz3DVZvx/a0KN4m2htECkoPwrkIiMYhKFYFfMR0dGfAApZHFU0dbNtul6
 NmYe+lq9T32/KoZ9hKaEoQAkYi4MZA3t8M3M8srjs6js/rXQ2FTI8aVOVhXg
X-ME-Proxy: <xmx:CnYuazbt0-5PPzXK0S9ErxljGMa7DtnuQEZ7AaAuCkjTzkerTXoWpg>
 <xmx:CnYua_5mEBMyqK0ccqooIEWth89Blyin4bm4TlhoYEnYmElLdKLXvg>
 <xmx:CnYua4kBcq5MayzwkWT-cxXSzwnZTfJs_la3hhlbJdi1J-QPhFI0WA>
 <xmx:CnYua_EKr7MXAYkeSFV6Lh4Ujx4m9QmSwVzgIcewksOyvzMUfEBf6Q>
 <xmx:C3YuaxHHQTGm40wj9DEmiP6nXgR-lUw51tDUvLLxUxP1uPmXT7k8I6Oc>
Feedback-ID: i9dce4b48:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 08:56:23 -0500 (EST)
From: Baran Tuna <barant@fastmail.com>
To: Austin Zheng <austin.zheng@amd.com>, Jun Lei <jun.lei@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Qingqing Zhuo <Qingqing.Zhuo@amd.com>, Roman Li <roman.li@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2] drm/amd/display: Report USR retraining support correctly
 in DML2
Date: Fri, 25 Dec 2026 16:56:09 +0300
Message-ID: <6cde428cf2e222f12fe0f1d03eed712de909a9fd.1798206848.git.barant@fastmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dml_print_mode_support() tests the address of USRRetrainingSupport[j].
The address is always non-NULL, so the diagnostic reports "Supported"
even when USR retraining is required and the support flag is clear.

Read the flag directly, as the mode validation code already does, so
the diagnostic reports "NOT Supported" in that case.

Found by Coccinelle using scripts/coccinelle/misc/test_addr.cocci.

Fixes: 7966f319c66d ("drm/amd/display: Introduce DML2")
Signed-off-by: Baran Tuna <barant@fastmail.com>
---
Changes in v2:
- Add the missing Fixes trailer.
- No code changes.

Link to v1: https://lore.kernel.org/all/407032eaa3e64e86a518eaa1c5b6b0b6c474e8e6.1796670858.git.barant@fastmail.com/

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

