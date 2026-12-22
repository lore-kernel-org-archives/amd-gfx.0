Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8165C606A689
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQrtgtp1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2029410F6CB;
	Tue, 22 Dec 2026 20:20:42 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DB1110F6CB
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:36 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-68215b119ddso716106d50.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970835; x=1798575635; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LZWukcH3B/EDn+p+tT6JZ9wcDFXB1ZwIOBWNvUBrOnA=;
 b=KQrtgtp1DSB4n0Q8uxaxFn50XnODfmeBo8bd0pVYmCQie1pEAhotIFO8sDCvviMkiH
 CfnUtOCD6Wvr5Gf3H9Vg5kkClH08oGVBlWAUHL6b7WttAGWdWSOIYhv0Ona3vK/n5rQF
 N6U5Ka+gPTqvI9H+V4zmclviTBL+5suZ2cKiIasVzoMppWI3InpdkODhNoPT9SGvYL/C
 7dtlU/Zwfji39yA0Ou+I6KjvyC/hnPMWafGnyhkgq7lbKvgFYKffqOIYlIG148A/gccn
 bvnsB5YOAPoT5vfCS7uXwH9s6WcXKIGkXi7k4MnBw6gueJMUvSt2VGjdM/DqnQstARn5
 eJaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970835; x=1798575635;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LZWukcH3B/EDn+p+tT6JZ9wcDFXB1ZwIOBWNvUBrOnA=;
 b=QLwlai4MX9+lsCEwHTVH3mwZyrXk8AHnzVls67MWKYIfkAbUUuKe82LqaNpFPAa+6b
 Wiha1jKj8qXeUsdOBstF+IHDUS7PfhLoDeQqwL38BEqu/rHkWhRyf9VvpbVX4fyLmK2l
 GZb2zpPjrms0M0LQJh/km0IR8OkP/Mc+jhsa2Hs7dSLrSYie6rRnOW+aX9fVR7mcbFYL
 RVpFeeDUOByW4Auq8zNmMHQ9GFAk4Jv5T+xwRJiuh+mGtELzsc2LIf0kvYcaXOlpgpzp
 Zk0ZNflACJ/6x2Be9DZFA33/CMeVaTBZu7pPGVR35WKlZzJGG+zw4o7bNDzWrtNQhaDW
 PESQ==
X-Gm-Message-State: AB4q+uE7Vnt+EHhI+L9QLmvdj8T0ex5EFw2tpHXDYo1S9qUk4T2hQQk0
 lol1NwlOtjM4r0a1yqz5nH+eSKHPFbzZn0KiGjXH46QyRSi49biX+fF/
X-Gm-Gg: AZFdTZdAKl9bCWnS/6BrhlUuuN339CePjNDJ4ANDnqHpS+Onz+7dCnFdECaGhq9poai
 JoHIl0PGLDWgTjJZMUWgG4liLYJYzMGj7uflIMykkhexh+AqLpbMEOeNHYjdBEN7wMjxIBQUcEl
 EniE9olZ19hmPeZ1h1uoS1fRchK2eI5pmiwnD7rsKbnLy01OnJh3v6jeh/fFrnUH7jnKTpb+n5I
 ttYh9gAnBonHyS2Nk05bs2AwXkDq+ohB0LfgUkk/dRXs6vQW8YlRealnHm0mcMb7tYGPejhsiMO
 PsDVnQ71O1LifTSU91BXkoYGYO+VnGMnOwDDYSZYMYyAJmy7y8J2xy3O6/+JmlfF7fQtI1Z4oSx
 zKSC4s2A3X6Z5/Re3gtCTX0F3b5qzrceLJ0dZslWSTRa786QljALMkAsow3ZYR0V9AyDm+R/o1O
 t0bocukG8LxcOjHcSxseBB0w4waRzwm9cpkfuiKic9B09Zcb3cZ8y6pS9kdxpea4xf+2nQ0hzMo
 A7NtsUnfr5rFOjY6F6bC19FYsXXXdMebeJgLvglhumkkK7a7WUL2cH+/dsX0v+KT8j0MmJ8Hwux
 +r/XYTgaO8Dd/jG7Uw3xXYtf5phsfguW1BTFUpgJa5SokGW+xXwP3cPMDDcT9mfnHD8PwAiCG+K
 YPuDHIqWqA19YinMPCWc78ZUsM8ZJ1wRWuNYpM8DTYAWntyODE+Krkq1cpZfbr3I=
X-Received: by 2002:a05:690e:1444:b0:67e:bb56:2523 with SMTP id
 956f58d0204a3-6820eb022famr1225671d50.31.1797970835176; 
 Tue, 22 Dec 2026 12:20:35 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d94d680dsm4545316d50.15.2026.12.22.12.20.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:34 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:33 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:29 -0500
Subject: [PATCH RFC 3/5] parisc: add flush_mapping_user_aliases()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-3-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5411; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=9HIazcVt94e0fkSnvnIaNrCb7FbEG1GJcOW441w3YBU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bndLL41aMbU48oCyXkTjYd8J+86LvZ4z6dZnaznb/
 Og4o4yPHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTGBDRBoYgICFgS83Ma/USMdIz1TbUM8Q
 yNAxYuDiFICpntzN8D9+9Yrvv7siEzp8FGYqf985dZ3CZNNlB96drtgblWLQmraW4X9GrORLSVd
 uK5Fyhx1sSxqXz5tvdZk75ufhnGOPu35WSPMCAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DMA on PA-RISC snoops the data cache at the page's kernel linear-map
address. A driver that maps DMA pages cached into userspace with
vmf_insert_pfn() (TTM does, for GTT buffers) gets userspace mappings at
arbitrary cache colors, and on CPUs with virtually indexed caches lines
held at those colors are not coherent with the device in either
direction.

Add flush_mapping_user_aliases(), which walks every userspace mapping
of a range of an address_space with walk_page_mapping() and flushes each
mapped page with __flush_cache_page(). Drivers cannot do this
themselves: neither walk_page_mapping() nor flush_cache_page() is
exported.

Before a device reads the pages, only those that userspace wrote need a
flush. With written_only, flush the pages with _PAGE_DIRTY set and clear
it, as ptep_clear_flush_young() clears _PAGE_ACCESSED.

The TLB miss handlers update PTEs without a lock unless
CONFIG_TLB_PTLOCK=y, so a miss on another CPU that races with clearing
_PAGE_DIRTY can leave a dirty TLB entry for a clean PTE. Writes through
it are not flushed until the next call without written_only.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/include/asm/cacheflush.h |  3 ++
 arch/parisc/kernel/cache.c           | 65 ++++++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)

diff --git a/arch/parisc/include/asm/cacheflush.h b/arch/parisc/include/asm/cacheflush.h
index 8394718870e1..f30be90e1ca4 100644
--- a/arch/parisc/include/asm/cacheflush.h
+++ b/arch/parisc/include/asm/cacheflush.h
@@ -71,6 +71,9 @@ void copy_to_user_page(struct vm_area_struct *vma, struct page *page,
 		unsigned long user_vaddr, void *dst, void *src, int len);
 void copy_from_user_page(struct vm_area_struct *vma, struct page *page,
 		unsigned long user_vaddr, void *dst, void *src, int len);
+struct address_space;
+void flush_mapping_user_aliases(struct address_space *mapping, pgoff_t first,
+				unsigned long nr_pages, bool written_only);
 void flush_cache_page(struct vm_area_struct *vma, unsigned long vmaddr,
 		unsigned long pfn);
 void flush_cache_range(struct vm_area_struct *vma,
diff --git a/arch/parisc/kernel/cache.c b/arch/parisc/kernel/cache.c
index 98200b6b5b82..cacfc47e0663 100644
--- a/arch/parisc/kernel/cache.c
+++ b/arch/parisc/kernel/cache.c
@@ -17,6 +17,7 @@
 #include <linux/module.h>
 #include <linux/seq_file.h>
 #include <linux/pagemap.h>
+#include <linux/pagewalk.h>
 #include <linux/sched.h>
 #include <linux/sched/mm.h>
 #include <linux/syscalls.h>
@@ -773,6 +774,70 @@ void flush_cache_page(struct vm_area_struct *vma, unsigned long vmaddr, unsigned
 	__flush_cache_page(vma, vmaddr, PFN_PHYS(pfn));
 }
 
+static int flush_user_alias_pte(pte_t *ptep, unsigned long addr,
+				unsigned long next, struct mm_walk *walk)
+{
+	bool *written_only = walk->private;
+	pte_t pte = ptep_get(ptep);
+
+	if (!pte_present(pte) || (*written_only && !pte_dirty(pte)))
+		return 0;
+
+	/*
+	 * __flush_cache_page() purges the TLB entry, so the next write traps.
+	 * The TLB miss handlers take no lock unless CONFIG_TLB_PTLOCK=y, so a
+	 * miss on another CPU that read the PTE before set_pte() can still
+	 * insert a dirty TLB entry after the purge.
+	 */
+	if (*written_only)
+		set_pte(ptep, pte_mkclean(pte));
+	__flush_cache_page(walk->vma, addr, PFN_PHYS(pte_pfn(pte)));
+	return 0;
+}
+
+/* Without this, the walk skips VM_PFNMAP, which vmf_insert_pfn() needs. */
+static int flush_user_alias_test_walk(unsigned long start, unsigned long end,
+				      struct mm_walk *walk)
+{
+	return 0;
+}
+
+static const struct mm_walk_ops flush_user_alias_ops = {
+	.pte_entry	= flush_user_alias_pte,
+	.test_walk	= flush_user_alias_test_walk,
+};
+
+/**
+ * flush_mapping_user_aliases - flush userspace mappings of device pages
+ * @mapping: address space that userspace mmap()s the pages through
+ * @first: page offset of the first page in @mapping
+ * @nr_pages: number of pages
+ * @written_only: flush only pages that userspace wrote since the last call
+ *
+ * For drivers that map DMA memory cached into userspace with
+ * vmf_insert_pfn() and friends. DMA snoops the cache at the kernel
+ * linear-map address, so lines that userspace has at another cache
+ * color are not coherent with the device. Write back and invalidate
+ * them along every userspace mapping of the pages in @mapping.
+ *
+ * Before a device reads the pages, only lines that userspace wrote need
+ * to be written back, and only pages with _PAGE_DIRTY can hold those: the
+ * dirty-bit trap sets it on the first write through a TLB entry. With
+ * @written_only, flush only those pages and clear _PAGE_DIRTY, so the
+ * next call flushes only pages written in between. Before a device
+ * writes the pages, userspace may hold clean lines that would go stale,
+ * so flush every page that is mapped.
+ */
+void flush_mapping_user_aliases(struct address_space *mapping, pgoff_t first,
+				unsigned long nr_pages, bool written_only)
+{
+	i_mmap_lock_read(mapping);
+	walk_page_mapping(mapping, first, nr_pages, &flush_user_alias_ops,
+			  &written_only);
+	i_mmap_unlock_read(mapping);
+}
+EXPORT_SYMBOL_GPL(flush_mapping_user_aliases);
+
 void flush_anon_page(struct vm_area_struct *vma, struct page *page, unsigned long vmaddr)
 {
 	if (!PageAnon(page))

-- 
2.56.1

