Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E03606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0675510EC41;
	Sat,  2 Jan 2027 10:51:38 +0000 (UTC)
X-Greylist: delayed 83083 seconds by postgrey-1.36 at gabe;
 Wed, 30 Dec 2026 11:12:33 UTC
Received: from fraori-sdnproxy-3.icoremail.net
 (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
 by gabe.freedesktop.org (Postfix) with ESMTP id 4C99410E5B9;
 Wed, 30 Dec 2026 11:12:32 +0000 (UTC)
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
 by ud-1 (Coremail) with UTF8SMTPA id MgGowEBmyG0L5zRr98ICAA--.5328S2;
 Wed, 30 Dec 2026 19:12:28 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: alexander.deucher@amd.com,
	Christian Koenig <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 cesun102@amd.com, hawking.zhang@amd.com, contact@extraqube.com
Subject: Re: [PATCH] drm/amdgpu: Accept the BACO reset method at device
 initialization
Date: Wed, 30 Dec 2026 19:12:05 +0800
Message-Id: <20261230111205.2199059-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230-baco-v1-1-9ba232608c89@ncti-gba.cn>
References: <20261230-baco-v1-1-9ba232608c89@ncti-gba.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: MgGowEBmyG0L5zRr98ICAA--.5328S2
X-Coremail-Antispam: 1UD129KBjvdXoWrCFy5ZF1fZw4ktw45XF47urg_yoWxXrcEkr
 W5Ga4UXwn8XF1Sg342yr12qrsrJFZrCryfZw18WF13K3yxKw1IvF97J39avryxKr45Z3yU
 GF4Yg34a9w109jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbxkYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
 8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0
 cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z2
 80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
 zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
 8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1DMxkI
 ecxEwVAFwVW8KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
 02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_
 Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
 CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
 6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU5
 pT5tUUUUU==
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwATAms0s+wEzAACsY
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex and Christian,

> The ASIC reset hooks do not select it from reset_method.

I missed the direct return of amdgpu_reset_method in
soc_v1_0_asic_reset_method(). With v1, 4 can still be interpreted as
AMD_RESET_METHOD_LINK, even though it was documented as BACO.

Please hold off on applying v1. For v2, I propose keeping 4 as the
documented BACO value and accepting 5 as an alias, since the reporter
already uses 5 via sysfs. I'd normalize both at the module parameter
boundary so the internal LINK value stays out of the user interface.

Would you prefer to keep that alias or support only 4 for BACO?

Thanks,
zengwenzheng

