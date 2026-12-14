Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1E7606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=rOe9aejt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=QM5yIYuF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90ADA10FC22;
	Tue, 15 Dec 2026 08:05:36 +0000 (UTC)
Received: from send288.i.mail.ru (send288.i.mail.ru [95.163.59.127])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5043010E89F;
 Mon, 14 Dec 2026 23:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:X-Cloud-Ids;
 bh=Xw7+Xe+RyyximoeikWEQ7tFOPjo4KxHwpSsURyo3aFw=; t=1797290349; x=1797380349; 
 b=rOe9aejtGJ+db8JNVMcur6jxuz034AScBVVsK3rEafm2wQRE0SY8GC/cvP8uZRRjbVShMSuxVko
 5T6on9yaZ5lkcpTqOPM6/6kT1eoy/xWnPwxgh+x4MV2d/oF+ouBQw6cjO3W4puw+3HCnGXfww/3jL
 y2E1ZadB5kMOKbwx5LPfMpsdOsZmOdX0gF6jHUTJmafIBVBIwaOanrJayEq/kTjolctePFIG29JrA
 35o9GFe2BX9B1bvvSxSBuTElP5pUJA9DqLH3uIZqh+/ZPpCUNEz2DsliRHLXpo282Nu9qj1PzlH+y
 X24b6Ys5TqyZSbRaeeob55dLWNXKgF+3Q2ng==;
Received: from [10.113.144.139] (port=32798 helo=send80.i.mail.ru)
 by exim-fallback-f9bf84c55-4bc99 with esmtp (envelope-from
 <listdansp@mail.ru>)
 id 1xdFJz-000000009cJ-05dA; Tue, 15 Dec 2026 02:19:07 +0300
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-Id:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
 X-Cloud-Ids:Disposition-Notification-To;
 bh=Xw7+Xe+RyyximoeikWEQ7tFOPjo4KxHwpSsURyo3aFw=; t=1797290347; x=1797380347; 
 b=QM5yIYuFLciYDRNLENK2PIOYco2Sj/4EnGNAr3H0agtuVdU8qYphhpcRxJlfkyF0jGTwxYx6GNK
 8KRb/vckH/hXCc9utgkBWtlOJWu/76KZaIAPWEJalyCF4Zi7BUro/1tsWL2Q2p/yRK1EKS6u2djes
 aT0GRFgEH+7KH3Uv+q3A3/68FWSicIF0RBli8+ikZ0XPiBnzuLm3RVCvW5KMyt9SP1kQBYZWdTwpP
 dA3j777KhRbPo9qprKGJYy8xThVC88pPyL9rnbgvcVLjPbpueFkgm19xJLMvfzRo3oC/F6PTKSso2
 eYXJj6//VC0rkzZF0GZEtLwQOS49pGQffy/Q==;
Received: by exim-smtp-bb7b48ccf-bhj42 with esmtpa (envelope-from
 <listdansp@mail.ru>)
 id 1xdFJs-000000006gH-33vx; Tue, 15 Dec 2026 02:19:01 +0300
From: Danila Chernetsov <listdansp@mail.ru>
To: Alex Deucher <alexander.deucher@amd.com>
Cc: Danila Chernetsov <listdansp@mail.ru>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 lvc-project@linuxtesting.org
Subject: [PATCH v2] drm/amdgpu/gfx6: bail out of TCC setup when all TCCs are
 disabled
Date: Mon, 14 Dec 2026 23:18:12 +0000
Message-Id: <20261214231812.1581194-1-listdansp@mail.ru>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-265653@kernel.org>
References: <sashiko-outbox-265653@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9E214178280D3F9D744FD280BC09A0DC9074993BF3562AA98182A05F5380850404C228DA9ACA6FE27418D5B22119FCE7D3DE06ABAFEAF67058AF11E5FB003156EF925CE59186F125F923BEDF768011A45
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE72407438AC6002944EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566E348064C9C6942FC21316A5D3A37870283069C3C9A10EB95EC0FF2D3683B6B018EEF46B7454FC60B9742502CCDD46D0D4D3DDB508812D900F6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0F60A601881DBAB3C8941B15DA834481F9449624AB7ADAF37BA3038C0950A5D36D5E8D9A59859A8B6594FA0783A188A1476E601842F6C81A1F004C906525384303E02D724532EE2C3F43C7A68FF6260569E8FC8737B5C2249EC8D19AE6D49635B68655334FD4449CB9ECD01F8117BC8BEAAAE862A0553A39223F8577A6DFFEA7C6898EBFCB5D2929543847C11F186F3C59DAA53EE0834AAEE
X-C1DE0DAB: 0D63561A33F958A5BF90CB783F6758D45002B1117B3ED6960FFA1DE3ED0FAD1D4A0A47EBA01A636AC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD7CDACFCF909860626A186E92D2455F1313753DE987AAD7D72AE163D1C3AA1A87E77C5D9E92540650C79554A2A7244132F0C003246764559E58C12E6D310A6D53972D20C7389F068BA71A35648BE338CE9510FB958DCE06DB58C12E6D310A6D53A16EC4B4EECACEB3
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE1918E10F71CB4DF9F9677DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6596EF97C5C0C088D3DB4AEACC52F7D0F8B747E74F012A9F1D0CA340B1E224C30A0BD68F63E27D381DFB8341EE9D5BE9A0A5A6E858AF1EDD9924B33B2A6DC504B93D83EA120726C0A4D39A4D55D2591C6014C41F94D744909CE04437D853D7CD20871FE3B1D98EC473624A389F0E278DBF4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWO+2dWf23CnOe+eya20PhEY=
X-Mailru-Sender: 4CE1109FD677D277CCA829E46AA49FF523175470EB016680B951B70A5BD4BD8E7CCCDA45FC489080DE369B216F14D11CC53BD13D3F6EEB2F3DDE9B364B0DF289C95E31D8FCF52BE1594FB4C9F0DBF4120D4ABDE8C577C2ED
X-Mras: Ok
X-Mailru-Src: fallback
X-7564579A: 646B95376F6C166E
X-77F55803: 6242723A09DB00B476FCBD4BBD79E7C86FF763D5D63C129017802088F768AE99049FFFDB7839CE9E85CB2CF4CC87817989C5E141D2A74A1B765F272DD4956610B15CD5C2C1A862E08B1FB0B36EFB143F
X-7FA49CB5: 0D63561A33F958A5701ED18875685D8B5002B1117B3ED696A5D8EA447E978867AC567EEE93B47CDB02ED4CEA229C1FA827C277FBC8AE2E8BB69D43C377C0EFE9
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+OYcBso8Zm+oliTz8oZwnDrFsY77LZRcHyw5ht0smWrfSeTW5FiI8avd9v29gUBslpLaIlvAR6h4id02YH9mgeCTAyYoNlVO8a+WKuZpDptB9pB1aGmXYM8w=
X-Mailru-MI: 20000080020000000000000800
X-Mras: Ok
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gfx_v6_0_setup_tcc() programs TCP_ADDR_CONFIG.NUM_TCC_BANKS with
num_active_tcc - 1, where num_active_tcc counts the TCCs left after
filtering the TCP_CHAN_STEER mapping with the disable mask read from
CGTS_TCC_DISABLE | CGTS_USER_TCC_DISABLE.

If that mask covers every TCC, num_active_tcc becomes zero and the
unsigned subtraction wraps around. REG_SET_FIELD() truncates the value
to the 4-bit field, so TCP_ADDR_CONFIG ends up programmed with
NUM_TCC_BANKS = 15 (16 banks) while TCP_CHAN_STEER is zeroed and every
TCP channel would be steered to TCC 0.

The preceding WARN_ON cannot catch this case: when every TCC is
disabled, num_max_active_tcc is zero as well, so the check compares
zero against zero and the misconfiguration is written silently.
CGTS_USER_TCC_DISABLE is writable and not under the driver's control,
so a fully covered mask cannot be ruled out; a failed MMIO read (all
ones) produces the same fully covered mask.

Bail out early when no usable TCC is left: warn and return as soon as
num_max_active_tcc is found to be zero, before reading TCP_CHAN_STEER,
and return after the existing WARN_ON when the steering mapping
references no enabled TCC at all. In both cases leave the TCP
registers untouched, as is already done when no TCC is disabled.
Record the disabled TCC mask before bailing out, as it is reported to
userspace through the AMDGPU_INFO_DEV_INFO query.

Found by code inspection; no affected hardware was available to test.

Fixes: fe2b84f9228e ("drm/amdgpu/gfx6: Support harvested SI chips with disabled TCCs (v2)")
Signed-off-by: Danila Chernetsov <listdansp@mail.ru>
---
v2: also bail out with WARN_ON when num_max_active_tcc is zero, before
    reading TCP_CHAN_STEER, so a fully covered mask is caught even when
    the steering registers read back all ones; use a plain if after the
    mismatch WARN_ON to avoid a duplicate warning; document the
    failed-read case in the commit message; reword the fallback
    description and tighten the wording.
---
 drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
index a5553d181d97..5fa73600b1f6 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
@@ -1621,6 +1621,12 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_device *adev)
 
 	num_max_active_tcc = num_max_tcc - hweight32(dis_tcc_mask);
 
+	adev->gfx.config.tcc_disabled_mask = dis_tcc_mask;
+
+	/* No usable TCC: leave the TCP registers untouched. */
+	if (WARN_ON(!num_max_active_tcc))
+		return;
+
 	/* Each 4-bit nibble contains the index of a TCC used by all TCPs */
 	chan_steer = RREG32(mmTCP_CHAN_STEER_LO) | ((u64)RREG32(mmTCP_CHAN_STEER_HI) << 32ull);
 
@@ -1640,6 +1646,10 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_device *adev)
 
 	WARN_ON(num_active_tcc != num_max_active_tcc);
 
+	/* The steering mapping referenced no enabled TCC. */
+	if (!num_active_tcc)
+		return;
+
 	/* Patch number of TCCs used by TCPs */
 	tcp_addr_config = REG_SET_FIELD(RREG32(mmTCP_ADDR_CONFIG),
 					TCP_ADDR_CONFIG, NUM_TCC_BANKS,
@@ -1648,8 +1658,6 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_device *adev)
 	WREG32(mmTCP_ADDR_CONFIG, tcp_addr_config);
 	WREG32(mmTCP_CHAN_STEER_HI, upper_32_bits(patched_chan_steer));
 	WREG32(mmTCP_CHAN_STEER_LO, lower_32_bits(patched_chan_steer));
-
-	adev->gfx.config.tcc_disabled_mask = dis_tcc_mask;
 }
 
 static void gfx_v6_0_config_init(struct amdgpu_device *adev)
-- 
2.25.1

