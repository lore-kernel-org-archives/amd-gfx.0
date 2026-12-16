Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE7D606A32E
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWkswwkT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68CC1112D92;
	Thu, 17 Dec 2026 08:06:00 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4591112AE0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 16:45:21 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so21438085e9.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797439520; x=1798044320; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xE/19nH53PfCHtt/ySSa9KBpr0cRQHgJAbmzntojZz0=;
 b=OWkswwkTGB198/a2w+QpdRUF9yUmeUqTMcrJLq+V6dkyvRNSuK9DSbgux8YUhi/Ik/
 3DVTDA+sCvWZgKjRi4nHI9API2wYUUlYSq4bF0/MSNoFKTfdQ+E9ZR+P5p9o20LDC585
 nEkNwEWpWCc91qslPTQ3TEOXx8bn4yme19TeXyFtVnGhBQz4EEaaS9njGNkFsu2hkrVa
 PT2Lx8b36Tg9eqKKXQ5T+FxJv6+snKQ/xAquX4CVTU0ieP9OtErySQOPpejb2tuB3GMt
 jsG7mqNV79X3H8FZZote3k3B2SPlbaODxjlOpofYmPtkGZ3JfAJCqZ1rptmI524PkS8P
 8fZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797439520; x=1798044320;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xE/19nH53PfCHtt/ySSa9KBpr0cRQHgJAbmzntojZz0=;
 b=0ARU/8/6tjWC0Cg/PzEEnsG0fvf8FYmnp5bZiKDsIj3c87TN0fUU2+KBccxtNnOXvN
 o9TRg6D/mctkgnXLksi7hRWfjYfkzS/UDJa7jWj5XKvkR+7M1fmCv7GB12KOKYg3jydj
 owEMBnytG0Sa3BbU17HrLnvYF1toqbMjaPV5W9hGTfmxVFqUb9+1cyF+Rrx/c2HKk9Cl
 j6duDbNamhbwYZqqx8+FO+lW/sJTriigZ0qGiEjRkGY620z5xMjR9I+M8tNavaLzFB0/
 TwtPZo8zTItO94nRX+iH5Ql/+yXv1eYQ5ytMV+LIRHu2zWIe6E2dYydiuBfIcDbmkffZ
 zlXw==
X-Gm-Message-State: AB4q+uHr1YWAFpUERmWJ/KL4XqbD5o2hKdTsPrNi6a0y5jlHMiUT82l0
 wK1wZshHuIcPFoLc7Jkd8ixIyNoESBiIcuK0NZP1vsIA2HlJhZWng9cChhj3JSQc
X-Gm-Gg: AZFdTZfeE9M5+7DaHLhdtNCvb1/HL5aIEgAPQdXDT95fDxcQED6x/6Lhu9zmYUSpv7M
 43qyWawkjFqsD74RSgXEp8hhFIRXtdbbmTrIgiz91noYxI9XGEEz8HaNLESBsRMil0nQDDq3a/w
 6hZP6EHy5rccnYpVtpJsfc1/NCAU0hok+A5OqQzi+x/xgOjV2Fm/gsjysME84qx0JJAg7dntMvu
 8deRY+IVKME4LK8prgUpbFenGEaK9D7ygv3AnLFid8Pl5Y5wxE70g110OhnPWFE6nL4EufhsVuf
 Wt3PEZzOZJ9QrC7zW6osVPqauzwCFkW3uEIpL0O2lhRDpgb5IeqtHT84eD7JR4T8G44MQU2EL7Q
 qulxUz2d0D0aOOwNbkp40bZ0HaGbv63k4YX2ye2O2vWptlssFjFOe0i3OkpeDGoJqmNRRqsDhfq
 hPuw2mrXQPojuh1ORw34BQdNrqwp3ehpnmPdcscQdkCdGfKDFGxJbk5cFp5MDkaSPnQXG3qIHIs
 inmq9aWyZSKTgmUqIMW7uhjz678Xm8deH6D1W3xoTjdf6+mqKDNqgkfL0Dn9XrwnMIuTu7rzVpM
 V2xGKCvdOzl/1VosxcDHeTGCx+FTirnItpnvAKtiftTekq7lCjp1BgARDdSBAAJMJt/5W0mY/7D
 JW1urC+0=
X-Received: by 2002:a05:600c:3490:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bd92d3d61fmr61339515e9.13.1797439520138; 
 Wed, 16 Dec 2026 08:45:20 -0800 (PST)
Received: from fedora ([193.165.157.230]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm6612518f8f.31.2026.12.16.08.45.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:45:19 -0800 (PST)
From: =?UTF-8?q?Pavel=20Ondra=C4=8Dka?= <pavel.ondracka@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, daniel@0x0f.com,
 dri-devel@lists.freedesktop.org, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH] drm/radeon: Unregister the DRM device on PCI remove
Date: Wed, 16 Dec 2026 17:44:42 +0100
Message-ID: <20261216164442.1778955-1-pavel.ondracka@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:58 +0000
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

Removing drm_put_dev also dropped the call to drm_dev_unregister.
This skips radeon_driver_unload_kms on unbind or module unload and
can trigger a warning in irq_domain_remove.

Call drm_dev_unregister on PCI remove and leave the final
drm_dev_put to devres.

Fixes: 745bae76acdd ("drm/radeon: Remove calls to drm_put_dev()")
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/4897
Link: https://gitlab.freedesktop.org/mesa/mesa/-/jobs/119135816
Cc: stable@vger.kernel.org
Signed-off-by: Pavel Ondračka <pavel.ondracka@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_drv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon/radeon_drv.c
index 53d06053dec8..350ef7518b84 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -367,6 +367,13 @@ static int radeon_pci_probe(struct pci_dev *pdev,
 	return ret;
 }
 
+static void radeon_pci_remove(struct pci_dev *pdev)
+{
+	struct drm_device *dev = pci_get_drvdata(pdev);
+
+	drm_dev_unregister(dev);
+}
+
 static void
 radeon_pci_shutdown(struct pci_dev *pdev)
 {
@@ -620,6 +627,7 @@ static struct pci_driver radeon_kms_pci_driver = {
 	.name = DRIVER_NAME,
 	.id_table = pciidlist,
 	.probe = radeon_pci_probe,
+	.remove = radeon_pci_remove,
 	.shutdown = radeon_pci_shutdown,
 	.driver.pm = &radeon_pm_ops,
 };
-- 
2.56.1

