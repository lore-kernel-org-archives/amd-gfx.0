Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58065606A327
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:59:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D30E2112AEA;
	Thu, 10 Dec 2026 13:59:42 +0000 (UTC)
Received: from smtp.cecloud.com (smtp-pop-umt-2.cecloud.com [1.203.97.240])
 by gabe.freedesktop.org (Postfix) with ESMTP id 0218410E1D3;
 Thu, 10 Dec 2026 03:09:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp.cecloud.com (Postfix) with ESMTP id 91711900112;
 Thu, 10 Dec 2026 11:09:33 +0800 (CST)
X-MAIL-GRAY: 0
X-MAIL-DELIVERY: 1
X-SKE-CHECKED: 1
X-ABS-CHECKED: 1
X-ANTISPAM-LEVEL: 2
Received: from [10.56.52.9] (unknown [39.156.73.12])
 by smtp.cecloud.com (postfix) whith ESMTP id
 P849909T281470413304176S1796872172725817_; 
 Thu, 10 Dec 2026 11:09:33 +0800 (CST)
X-IP-DOMAINF: 1
X-RL-SENDER: pengli01@cestc.cn
X-SENDER: pengli01@cestc.cn
X-LOGIN-NAME: pengli01@cestc.cn
X-FST-TO: alex.hung@amd.com
X-RCPT-COUNT: 12
X-LOCAL-RCPT-COUNT: 0
X-MUTI-DOMAIN-COUNT: 0
X-SENDER-IP: 39.156.73.12
X-ATTACHMENT-NUM: 0
X-UNIQUE-TAG: <e06c3526f180f537bca1aea84e31ff8a>
X-System-Flag: 0
Message-ID: <bde4f552-1309-4765-9338-2616043478eb@cestc.cn>
Date: Thu, 10 Dec 2026 11:09:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: drop unneeded semicolon
From: Li Peng <pengli01@cestc.cn>
To: Alex Hung <alex.hung@amd.com>, "austin.zheng" <austin.zheng@amd.com>,
 "jun.lei" <jun.lei@amd.com>, "harry.wentland" <harry.wentland@amd.com>,
 "sunpeng.li" <sunpeng.li@amd.com>,
 "alexander.deucher" <alexander.deucher@amd.com>,
 "christian.koenig" <christian.koenig@amd.com>, airlied <airlied@gmail.com>,
 simona <simona@ffwll.ch>
Cc: siqueira <siqueira@igalia.com>, amd-gfx <amd-gfx@lists.freedesktop.org>,
 dri-devel <dri-devel@lists.freedesktop.org>
References: <202612081458123176402@cestc.cn>
 <85fe6297-c873-4609-8f5c-b0dfbce0ffbf@amd.com>
 <38aa7e17-d07b-4690-856b-500060b03266@cestc.cn>
Content-Language: en-US
In-Reply-To: <38aa7e17-d07b-4690-856b-500060b03266@cestc.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Li Peng <pengli01@cestc.cn>
---
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
index 384bdb0410f1..599e90e8ab47 100644
--- a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
+++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
@@ -102,7 +102,7 @@ void dmub_dcn60_reset(struct dmub_srv *dmub)
 	const uint32_t timeout_us = 1 * 1000 * 1000; //1s
 	const uint32_t poll_delay_us = 1; //1us
 	uint32_t i = 0;
-	uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;;
+	uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;
 
 	REG_GET(DMCUB_CNTL,
 			DMCUB_ENABLE, &enabled);
-- 
2.53.0


On 12/10/26 10:50, Li Peng wrote:
> Hi Alex,
> 
> Updated to v2.
> 
> Signed-off-by: Li Peng <pengli01@cestc.cn>
> ---
>  drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
> index 384bdb0410f1..599e90e8ab47 100644
> --- a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
> +++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
> @@ -102,7 +102,7 @@ void dmub_dcn60_reset(struct dmub_srv *dmub)
>  	const uint32_t timeout_us = 1 * 1000 * 1000; //1s
>  	const uint32_t poll_delay_us = 1; //1us
>  	uint32_t i = 0;
> -	uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;;
> +	uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;
>  
>  	REG_GET(DMCUB_CNTL,
>  			DMCUB_ENABLE, &enabled);


