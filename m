Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDFE606A32C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 19:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqJxh4pz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1C901124AC;
	Wed,  2 Dec 2026 19:56:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DA371124AF;
 Wed,  2 Dec 2026 19:56:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8FF2161805;
 Wed,  2 Dec 2026 19:56:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796241360;
 b=Kj2huQLota2Yg8uE0pSyholCTLpOhJzL43iPkIV/bhgGtqRfRBH4IqqfPi4HRuyv4bH6
 Oz0m1+XOVWCIIfLujk9NuANLvl3QlRCzrumzdLXofWwvpX7Vom2HsUS7WTYAWpolXYNVA
 ymVBcbFF2QS6udD5FhBF8ID13wahiP9Lktc2j8ZJq95bfSzPBF2Dji4uW+ByNUN6bgRhE
 urAc7vRMnPb79Ilxk/Oek5KAvcvJ86uuNz5j85QAfzA53LyR/rVY/0t6l211Yi6M5Oy9a
 oC2m+2A5fA2RGj3hQ6DJlvLzoo8+0pPTsupRM2M8qLX5ebCpBnjqetLBPRPcxb42lbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796241360;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=mcvULPjS0zjDq2pY/uTRIdK5y8gwf1sIEauH7ZybNA8=;
 b=A8/ijH+Qxeo8TZ1VXCrFiHQjtjs+13O5KEe0K/6C2swpL0We6DHwm7Q+zTi+i9VSGAbE
 FgaQPIfoIJqmNhFSfJjqONQNFyBEn4Y/4iNa91UgtB5XswipQuApwaAMTxsk1rJkh43Gs
 ftrkr8quZOCa9F4nn3Jz8TJ+8GVeM6dt63gf12IsyPZZJ6ZRRaAtXH0xv0TNbZs9JkLjn
 Dsx6GIwssyKn7ETYxfiIKblcEALOUPueAHJJsgolBXYOFlOqiLOnHMWfc1w4PPtXe3pH/
 7QoxeOYXE8YDMUYt/z4QEv58zch49BGaTTJiqww38Huh+nOYSSk4ouSuV57Fydhy2oQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 44B411F0089F;
 Wed,  2 Dec 2026 19:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796241360;
 bh=mcvULPjS0zjDq2pY/uTRIdK5y8gwf1sIEauH7ZybNA8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=HqJxh4pzDsJDrpWW42wWIw3WP6dRHhsDuYej6sBrCcOM8mMB+5XFKP0u47VZnubNI
 IDdUsCjTsyHuN5xNQghlxXAVzy7iDdrRRUO2GxiasoC/ad6q7VcF15nrS+v6zZI0k9
 ssOtfHiXMtm3wy4LWKPxAgXAySGFDS/xVCC/ciV7fdPFrKgxd7XB8zvHJMclnE/Afj
 3PwC+GXR1iruPhiDM+uvuOr39dzpOxL9wSU/+MKzye9T1djCL8lz/pLWqaoNSK7vee
 she6vnXXNezmf+JRvhzNZNclkWX9mhNg8lqBgpdgUT0n2TKnHfTM7acOuyFD2/o6Iy
 v0cXQyODdhS7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C650A4F60A;
 Wed,  2 Dec 2026 19:55:47 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:25:46 +0530
Subject: [PATCH] drm/amd/ras: fix heap overflow when appending bad page records
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-fix-u2-amdgpu-ras-umc-overflow-v1-1-ca3149ac7f69@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXNQQ6CMBCF4auQWTsJHYOmXsW4KO0UxwglHYsmh
 LtTdfkt3v9WUM7CCpdmhcyLqKSpwhwa8Hc3DYwSqoFaOhlqjxjlg4XQjWGYC2anWEaPaeEcn+m
 N595Z25lgIxHUyJy5Ln4H19vfWvoH+9e3Ctu2A7YxVg6CAAAA
X-Change-ID: 20261203-fix-u2-amdgpu-ras-umc-overflow-7ba9951d9f22
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 YiPeng Chai <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796241347; l=3034;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=GV02NNraT4eD+rCabkggQVwLS/5mmKod1QMqIHPgy9M=;
 b=jW/XDfys9qsXQOv+mk2vpNtxloHUqQjobUysMuo7skyaf/VAWj3T2XShw8pm30dC2NjhTdrWy
 DyFOJri/6+EBecVa7ePra7CFUITypuVcA4H/wiMdh892VfAQP4r0avg
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: bobmcd@tuta.io
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bob <bobmcd@tuta.io>

ras_umc_update_eeprom_ram_data() appends nr_page_pfns records to
data->bps, a heap array that ras_umc_realloc_err_data_space() grows in
steps aligned to 512 entries. It only reallocates when space_left is
exactly zero, which is enough only if every append is a power of two that
divides the allocation size, so that space_left always reaches zero
before the next append.

Commit 6cd157c105a0 ("drm/amd/ras: filter out invalid pages from
extended page addresses") made ras_umc_expand_row_pages() return only
the addresses that pass the sanity check, so the number of pages per
record can be any value from 1 to max_pages_per_row (16 or 128). With
0 < space_left < nr_page_pfns the check does not fire and the loop
writes past the end of data->bps. space_left (an int) then goes negative,
so "!space_left" never holds again and every following record writes
further beyond the allocation, by up to max_pages_per_row - 1 entries
each.

For example, after the array is filled up to 500 of 512 entries, a record
that yields 16 valid pages writes entries 500..515 into an array of 512.

The function is reached while loading the bad page records from the EEPROM
at probe time (ras_umc_load_bad_pages()) and when a new bad page is
added at runtime (ras_umc_add_bad_pages()).

Reallocate whenever the remaining space is smaller than what is about to
be appended. ras_umc_realloc_err_data_space() adds at least 256 entries
(ALIGN(old + 256, 512) - old >= 256), more than the at most 128 entries
of one record, so a single reallocation is enough.

This issue was found by manual code review with the help of an AI coding
assistant (Claude Opus 5.5), which also drafted this patch. It has been
compile-tested with W=1 and smatch on x86_64 allmodconfig (no new
warnings). It has not been runtime-tested: it needs a UniRAS-capable GPU
(UMC v12/v13/v15) with suitable bad page records, and no reproducer
was built.

Fixes: 6cd157c105a0 ("drm/amd/ras: filter out invalid pages from extended page addresses")
Signed-off-by: bob <bobmcd@tuta.io>
---
drm/amd/ras: fix heap overflow when appending bad page records
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 78560467ee84..b143a5a871e8 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -670,8 +670,8 @@ static int ras_umc_update_eeprom_ram_data(struct ras_core_context *ras_core,
 	if (!nr_page_pfns)
 		return 0;
 
-	if (!data->space_left &&
-		ras_umc_realloc_err_data_space(ras_core, data, 256))
+	if (data->space_left < (int)nr_page_pfns &&
+	    ras_umc_realloc_err_data_space(ras_core, data, 256))
 		return -ENOMEM;
 
 	for (j = 0; j < nr_page_pfns; j++) {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-u2-amdgpu-ras-umc-overflow-7ba9951d9f22

Best regards,
--  
bob <bobmcd@tuta.io>


