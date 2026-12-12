Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6786B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=mail.ru header.i=@mail.ru header.a=rsa-sha1 header.s=mail4 header.b=XLTWiheb;
	dkim=permerror header.d=mail.ru header.i=@mail.ru header.a=rsa-sha1 header.s=mail4 header.b=Mo9dW7gW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFB6B10F684;
	Mon, 14 Dec 2026 13:55:35 +0000 (UTC)
Authentication-Results: gabe.freedesktop.org;
	dkim=permerror (0-bit key) header.d=mail.ru header.i=@mail.ru header.b="XLTWiheb";
	dkim=permerror (0-bit key) header.d=mail.ru header.i=@mail.ru header.b="Mo9dW7gW";
	dkim-atps=neutral
X-Greylist: delayed 914 seconds by postgrey-1.36 at gabe;
 Sat, 12 Dec 2026 14:32:37 UTC
Received: from send288.i.mail.ru (send288.i.mail.ru [95.163.59.127])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FEE110E073
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 14:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:X-Cloud-Ids;
 bh=JkZ39/+XGj25iKMQrxjHRVFYlQtl8ry9X8rk7KDP6KI=; t=1797085957; x=1797175957; 
 b=XLTWihebhvGXSDMWprwyND0IPtk/RbUB11H6C4efvZZy7jhvDLc5ly9qAC1rVdSZP1q8VcEsnKd
 6H2MvTWbpetZghgpCFd3fjXqoZnpSfvlvzLZ7El4dQk7YZX6k/hljlFMvNUIsfd/R+eOS6sUOMgPL
 ZFo923h5U326jaIS4oE/LCQM3tTQvRe4zY0G2e2yhZ3OLlkj5RkYPKRrWXH59s6w6eLCaOIUNNL+g
 JePBJg3YGY7L6l0b8EgMKIxwXM0Bu7ty6RNMBlvllxnuzR6nOT1WMJMNqds1YLs+dJUzzkSg5oRZ3
 7zBxvAhzJIOMQVRE8eXbBYKY/ET6YbjutL2w==;
Received: from [10.113.120.7] (port=45550 helo=send58.i.mail.ru)
 by exim-fallback-f9bf84c55-p87dq with esmtp (envelope-from
 <listdansp@mail.ru>)
 id 1xcNuV-00000000Kub-3G5p; Sat, 12 Dec 2026 17:17:21 +0300
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:
 To:From:From:Sender:Reply-To:To:Cc:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
 X-Cloud-Ids:Disposition-Notification-To;
 bh=JkZ39/+XGj25iKMQrxjHRVFYlQtl8ry9X8rk7KDP6KI=; t=1797085035; x=1797175035; 
 b=Mo9dW7gWHsD8YmbOKRdNOBASnFSNQXcExnZ+h5cDciWUShfkU88ivbsgcGzWTQS+WB0pDl+JQpj
 euFGfpTugzlEpvIML4rx5lkCMimMgfwCrgzJYcShoS1wXmYDMbskhFYdyMbRWMdxnIm13PfGw78WM
 4+YqhEVs+x1w0KRP+mbBkv3VyneYf/I8Lj19U5I8uuJX2pzcEVTBy7rzWVf5b/ermpuEcl6ZSreSz
 0bCIg+muvOKDp1s7MdjRZAVHiVCwbWi5YGX7wguU6v+rJNnkxKCPzN/ef4V3AMkHoe0WX9kc0OQCa
 r5dLVTPzQPciDMGCmGMN3+gZbGNZy4zZwKrQ==;
Received: by exim-smtp-bb7b48ccf-czcpg with esmtpa (envelope-from
 <listdansp@mail.ru>)
 id 1xcNuP-000000007RA-0h50; Sat, 12 Dec 2026 17:17:09 +0300
From: Danila Chernetsov <listdansp@mail.ru>
To: Alex Deucher <alexander.deucher@amd.com>
Cc: Danila Chernetsov <listdansp@mail.ru>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 lvc-project@linuxtesting.org
Subject: [PATCH] drm/amdgpu/gfx6: bail out of TCC setup when all TCCs are
 disabled
Date: Sat, 12 Dec 2026 14:16:06 +0000
Message-Id: <20261212141606.848051-1-listdansp@mail.ru>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9717F3B0D40773F6D85AF2F596F17A0FEDC16C11AED4A8D1A182A05F53808504068BED3B1D686C7713DE06ABAFEAF67058705C0656994DCEB418E94932327BA24661B221002496221
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE77545ECFDF1E157EBEA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB5533756698DFCFED964C47BC3715B83D27BDB0BA3D8B436E1AF97208826713DB625B7D1B8EEF46B7454FC60B9742502CCDD46D0D735DFC8FA7AC1207F6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C081F0255C1FF0F6138941B15DA834481F9449624AB7ADAF37BA3038C0950A5D36D5E8D9A59859A8B66B9F95712A9533C176E601842F6C81A1F004C906525384303E02D724532EE2C3F43C7A68FF6260569E8FC8737B5C2249EC8D19AE6D49635B68655334FD4449CB9ECD01F8117BC8BEAAAE862A0553A39223F8577A6DFFEA7CC6EABA9B74D0DA47B5C8C57E37DE458BEDA766A37F9254B7
X-C1DE0DAB: 0D63561A33F958A53E482CE518379CCF5002B1117B3ED6968532A9FAF2DDBF0C4869453249F34FA4C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD7CDACFCF90986062B2D1C9E48B6DC60AE2A7E19323554B12787CBDA4B9FA07AC7F3818F7AA440AD64EAF44D9B582CE87C8A4C02DF684249CC203C45FEA855C8F
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE1918E10F71CB4DF9F9677DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6598F77AD292621CE6BD0C5716F181EED50F78557B5B841CEC1F326ADBB8EFB2F7E3F08E55EDB5968CCB8341EE9D5BE9A0A8CC8326C212ACA6F3639A6EDFE52355FF7E52484EB3630F239A4D55D2591C6014C41F94D744909CE04437D853D7CD20871FE3B1D98EC473624A389F0E278DBF4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4ZrlAo0bq3TDyw5v+G6YiroYwJKiaTn5mGYM=
X-Mailru-Sender: 4CE1109FD677D277CCA829E46AA49FF55F502C2BA0838F11B951B70A5BD4BD8E29E5E0F2E87ECECC677B2005CA2493ACC53BD13D3F6EEB2F3DDE9B364B0DF289C95E31D8FCF52BE1594FB4C9F0DBF4120D4ABDE8C577C2ED
X-Mras: Ok
X-Mailru-Src: fallback
X-7564579A: B8F34718100C35BD
X-77F55803: 6242723A09DB00B487EF4F2ACC83E26B997A51E5E39772B9F52581BBCF88BA5A049FFFDB7839CE9E055025B9D2C02FD8F00616943BE7C490BBA53B806E8B26CE963DC9A129CC4C6DF64C8F59F55FF48E
X-7FA49CB5: 0D63561A33F958A51278C552604E3F2C5002B1117B3ED696FCF7B3ACB0D2B96AA744AD9922FCBB6E02ED4CEA229C1FA827C277FBC8AE2E8B04C5F7BF60D7824E
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+OYcBso8Zm+oliTz8oZwnDrFsY77LZRcHyw5ht0smWrfSeTW5FiI8avd9v29gUBslpLaIlvAR6h4id02YH9mgeCTAyYoNlVO8a56Sr4w3Lj7P+tmadpLWKPo=
X-Mailru-MI: 20000080020000000000000800
X-Mras: Ok
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:20 +0000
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
num_active_tcc - 1, where num_active_tcc is the number of TCCs left
after filtering the TCP_CHAN_STEER mapping with the disable mask read
from CGTS_TCC_DISABLE | CGTS_USER_TCC_DISABLE.

If that mask covers every TCC, num_active_tcc becomes zero and the
unsigned subtraction wraps around. REG_SET_FIELD() truncates the value
to the 4-bit field, so TCP_ADDR_CONFIG ends up programmed with
NUM_TCC_BANKS = 15 (16 banks) while TCP_CHAN_STEER is zeroed and every
TCP channel would be steered to TCC 0.

The preceding WARN_ON cannot catch this case: when every TCC is
disabled, num_max_active_tcc is zero as well, so the check compares
zero against zero and passes silently, and the misconfiguration is
written without any message in the log. CGTS_USER_TCC_DISABLE is
writable and not under the driver's control, so a fully covered mask
cannot be ruled out. A failed MMIO read (all ones) produces the same
fully covered mask.

Bail out early when no TCC is left active and keep the golden register
setup, which is what the driver did before TCC harvest support was
introduced. Record the disabled TCC mask before bailing out, as it is
reported to userspace through the AMDGPU_INFO_DEV_INFO query.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: fe2b84f9228e ("drm/amdgpu/gfx6: Support harvested SI chips with disabled TCCs (v2)")
Signed-off-by: Danila Chernetsov <listdansp@mail.ru>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
index a5553d181d97..85b58776636f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
@@ -1640,6 +1640,12 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_device *adev)
 
 	WARN_ON(num_active_tcc != num_max_active_tcc);
 
+	adev->gfx.config.tcc_disabled_mask = dis_tcc_mask;
+
+	/* No usable TCC: keep the golden setup instead of a wrapped count. */
+	if (WARN_ON(!num_active_tcc))
+		return;
+
 	/* Patch number of TCCs used by TCPs */
 	tcp_addr_config = REG_SET_FIELD(RREG32(mmTCP_ADDR_CONFIG),
 					TCP_ADDR_CONFIG, NUM_TCC_BANKS,
@@ -1649,7 +1655,6 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_device *adev)
 	WREG32(mmTCP_CHAN_STEER_HI, upper_32_bits(patched_chan_steer));
 	WREG32(mmTCP_CHAN_STEER_LO, lower_32_bits(patched_chan_steer));
 
-	adev->gfx.config.tcc_disabled_mask = dis_tcc_mask;
 }
 
 static void gfx_v6_0_config_init(struct amdgpu_device *adev)
-- 
2.25.1

