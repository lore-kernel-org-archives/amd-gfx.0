Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D45606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 10:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GFEjW50S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BB8C10E320;
	Tue, 15 Dec 2026 10:32:35 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012066.outbound.protection.outlook.com [40.107.209.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9534310E275
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:32:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KZHo8CIpRlKxJ/SzTfb9ZLyyqYAhH/cpScxhrNuMlpZEfAlOCj0jNXjkggkh6bP5iYz8ua1cAK+SIGLBcJMN9TQLdUtVAlMX0WUVV7Ozjra9/sAIZyNUeUl5AUpyRsTP2PQtZSoRN1qzG4sYPuRO9aXv8Rvemucnd7kmWpRmlSI4cpf3zl796AXpYjLk5JROUn22dnDx2LfjKObPMtmU+EdcFPqp3e7XPwGQUO870XZ0zEYVncL2JxfJLc+5t940/kQBVGBLkKR1UBfi/yjxuVL5C4mjdR5DmseFyIbcUW8FcyRjH7TophSkXCYb2ZquMmSZlnRDnKWQHBUpCqu4jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uF12iGZpFcoNU2Mz+HdIxlVYmOjgudOcVPeKTCN3xx8=;
 b=Mg7T2RtLl7xdrUOPcE7Iksjo6m8HU+3Pax9pii93PC/m7z/jbpraV7qF4kLnDYPxf+cdDbv9G8yZsvDgDljCFvoE6rePelHktnD1fkPt7FUMVR7bA2isVZ4HQ9MnrJAvYbYzyg5FiinI7Yh6Bd5VfCVDhmWTxTl9dexN0qh39cmLaENHYWNxd4O9hp6md+2Oi5aTv79rWC9jKNM21srmY5ArKnw8uiBX4gWZmdeDCAiFgGCkHh8wWdMRaLgin3bfJsuf2cg2tTNq+5IMXKg4VOu4fmr2zQ1lSliy1oUSffUD9EngqvwKroRXL/jzVJYwVs9vVkfD1XMWKo7VBAUDJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=163.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uF12iGZpFcoNU2Mz+HdIxlVYmOjgudOcVPeKTCN3xx8=;
 b=GFEjW50SC5/1ZYzYvURxPtGY4cZraGyfG4zQA05/6S3m+V/m4mkGy1mkucj2OLrAohA5cSvOblXGzzhNUETZEQHkw3XZhYdwSAwae5/QJOganNtj5PjN6jn2jExmPK/t1UEs81ShQC+5naO4+5QjevpBUP8czFqw2Bjblhtvobo=
Received: from DS1P220CA0017.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:44c::10) by
 SA5PPF634736581.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8cd)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Tue, 15 Dec
 2026 10:32:21 +0000
Received: from DM3PEPF000265BF.namprd03.prod.outlook.com
 (2603:10b6:8:44c:cafe::79) by DS1P220CA0017.outlook.office365.com
 (2603:10b6:8:44c::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:32:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BF.mail.protection.outlook.com (10.167.23.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:32:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:32:20 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 04:32:19 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: Ziheng Wei <zihengw03@163.com>, <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Emily Deng
 <Emily.Deng@amd.com>
Subject: Re: [PATCH v2 2/2] drm/amdgpu: cancel SR-IOV bad-page works in
 fini_hw before teardown
Date: Tue, 15 Dec 2026 18:32:18 +0800
Message-ID: <20261215103218.2129271-1-Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215030755.276310-2-zihengw03@163.com>
References: <20261215030755.276310-1-zihengw03@163.com>
 <20261215030755.276310-2-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BF:EE_|SA5PPF634736581:EE_
X-MS-Office365-Filtering-Correlation-Id: 99332250-f7ae-47c3-9742-08df5a96b3ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|4143699003|11063799006|5023799004|6133799003|261021121427099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|22082099003|18002099003|13003099007|56012099006|261009221227099003|261009223327099003|261009221727099003|261102123227099003|261009223027099003|261009220027099003|10067099003;
X-Microsoft-Antispam-Message-Info: hdpcsH4RT7Q7HTvmSFCSTrvnE3Cbr68iHV4vFVk74M34l3jh1XoqPlM7AmCTT8MdI8J5Ug5skOHAgqmZ7+UMzta0tHdGWHd2hWlZ04hZKTf7OiSp6wFEyZ8Q/G9Nhf1TpyvUt2qNfakTqfZfylsulxFYo1z7wVrEdD9aefXSJOplav0m5HqtA+JyJTuuNNwQJqZxRh727Dv8fNcpu6+Ffw/ty4rwuEyrcZbljcd/FaBwWg3ipkJzgzFs6ojDybXc8mo4+XKPWQEDn9EtnVCZnFDEQ3LcUNZXVLOUWI/BTSXA+HCAez0maZOLfwoqk/UKfJyzoUoKoOINu0NKR7N9KOGwXclR0pUgExnycJpdUQqcJAqYF+RT7hiVteFtEBgRJR9qjfAP6zN4ewMoapUxgQPIlQfZ+v/ad6GyY2tP44uhAdgAZbqGgbuQlgl2wxKxox7vP6bj+uVxhQJBnVGD3G9E/tXm2E/E9dKUwHkfo7vb/ONhZ+1d2U8TWHg/8QHBffeBNqZk2msQB1IGx8VfICLcgyPjvAjyz79Xr4p+NbHrrol5kSYvJBDpQxREMzqvT+fVF7BwGcr5nk8iJeJIoxhG7dvZ0Q6KTP1M8uW+bXtmctCuJAhkqHL+DzQ7PGWxxtRKFAdgx5Oi+tHrWncd5Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(4143699003)(11063799006)(5023799004)(6133799003)(261021121427099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(22082099003)(18002099003)(13003099007)(56012099006)(261009221227099003)(261009223327099003)(261009221727099003)(261102123227099003)(261009223027099003)(261009220027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DfMkRslmE0hHa+iL9+0qZl/Yn5w2AZa1mQhszEx8D4pA+1WwjASFmStX4WtqjemZ8nxNIfL33H1TyXjAXpxdk7k1qCAb3VXODjn/egzXciYbTzvl+J/JY30AMU/IAC1t26RlCwnZfUzDrnB/PhARdHkh8p4Z1FUjM2xtZ4fXhuBkIkId2dkLnWQwMR8CFhFWTnowv9P3cJ1ZAXmaouEgXkTq0dNp7qlV9sQJ/VapS2gKy13Gc72a/oiJifDXH0owg0DXGtSZtslJih0cXDu9PAMI0PjPpmt0e0XFC2QSKFYyeUeh+eziwykG/TTDkNeqAWn67OfLu3m2biFtL5ZEy4Iw/atHry4X1l5tp9pTBXCAorSgXHRED4uNGXOL7ZaOPBXxMIVxqEh8CJkcOzGBDneyhKhc/YovnWTg49Jk+B7Wyr8cH8dj3p9jktUc3PMy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:32:21.5244 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99332250-f7ae-47c3-9742-08df5a96b3ae
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF634736581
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 11:07, Ziheng Wei wrote:
> On SR-IOV VFs, mailbox interrupt handlers schedule
> virt->req_bad_pages_work and virt->handle_bad_pages_work onto the global
> system workqueue. Those workers stop vf2pf_work, access mailbox MMIO,
> read PF2VF exchange tables, update virt->virt_eh_data, reserve retired
> VRAM via TTM, and re-arm virt->vf2pf_work through
> amdgpu_virt_xchg_start_work(). Neither bad-page work item is canceled
> during teardown or suspend, so either worker can run concurrently with
> the FINI/suspend mailbox handshake or survive into amdgpu_ras_pre_fini(),
> amdgpu_device_ip_fini_early(), ttm_device_clear_dma_mappings(),
> amdgpu_device_unmap_mmio(), or amdgpu_virt_release_ras_err_handler_data(),
> causing use-after-free, unmapped MMIO access, or re-arming of
> vf2pf_work after teardown or suspend.
> 
> Consolidate both identical work handlers into amdgpu_virt.c and
> initialize vf2pf_work, req_bad_pages_work, and handle_bad_pages_work
> once in amdgpu_virt_init() when a VF is detected, rather than
> re-initializing them in mailbox IRQ setup. Guard mailbox IRQ scheduling
> with READ_ONCE(adev->shutdown), guard the bad-page workers with
> READ_ONCE(adev->shutdown) and pci_dev_is_disconnected(adev->pdev),
> defer bad-page notifications and work arriving while
> READ_ONCE(adev->in_suspend) is set into pending flags and replay them
> once in_suspend clears, make amdgpu_virt_xchg_stop_work()
> unconditionally cancel vf2pf_work on VFs, and drain both bad-page works
> along with vf2pf_work before amdgpu_virt_request_full_gpu(adev, false)
> in both amdgpu_device_fini_hw() and amdgpu_device_suspend(), as well as
> again after amdgpu_irq_fini_hw().
> 
> Found by LLM-assisted static analysis.
> Compile-tested only on x86_64; not tested on real hardware.
> 
> Fixes: 5da3d8820dd3 ("drm/amdgpu: Implement Runtime Bad Page query for VFs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> v1 -> v2:
> - Rebased onto amd-staging-drm-next (amdgpu_virt_xchg_{start,stop}_work()).
> - Consolidated bad-page workers into amdgpu_virt.c and initialized them
>   once in amdgpu_virt_init() instead of probing work.func internals.
> - Moved synchronous work cancellation before amdgpu_virt_request_full_gpu()
>   in both amdgpu_device_fini_hw() and amdgpu_device_suspend(), and again
>   after amdgpu_irq_fini_hw(), instead of inside
>   amdgpu_virt_release_ras_err_handler_data() behind adev->virt.ras_init_done.
> - Added READ_ONCE(adev->shutdown), pci_dev_is_disconnected(), and
>   in_suspend defer/replay guards and made amdgpu_virt_xchg_stop_work()
>   unconditionally cancel vf2pf_work on VFs.
> 
> v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 34 +++++++--
>  drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 72 ++++++++++++++++---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h      |  2 +
>  drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c | 17 +++--
>  drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c         | 51 ++++---------
>  drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c         | 51 ++++---------
>  6 files changed, 136 insertions(+), 91 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index 557292ea2..bdef55f7b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -4367,7 +4367,7 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
>  	if (adev->mman.initialized)
>  		drain_workqueue(adev->mman.bdev.wq);
>  
> -	adev->shutdown = true;
> +	WRITE_ONCE(adev->shutdown, true);
>  
>  	unregister_pm_notifier(&adev->pm_nb);
>  
> @@ -4375,8 +4375,10 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
>  	 * to avoid preemption on IB test
>  	 */
>  	if (amdgpu_sriov_vf(adev)) {
> -		amdgpu_virt_request_full_gpu(adev, false);
> +		cancel_work_sync(&adev->virt.req_bad_pages_work);
> +		cancel_work_sync(&adev->virt.handle_bad_pages_work);
>  		amdgpu_virt_xchg_stop_work(adev);
> +		amdgpu_virt_request_full_gpu(adev, false);
>  	}
>  
>  	amdgpu_device_set_pg_state(adev, AMD_PG_STATE_UNGATE);
> @@ -4415,6 +4417,12 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
>  
>  	amdgpu_irq_fini_hw(adev);
>  
> +	if (amdgpu_sriov_vf(adev)) {
> +		cancel_work_sync(&adev->virt.req_bad_pages_work);
> +		cancel_work_sync(&adev->virt.handle_bad_pages_work);
> +		amdgpu_virt_xchg_stop_work(adev);
> +	}
> +
>  	if (adev->mman.initialized)
>  		ttm_device_clear_dma_mappings(&adev->mman.bdev);
>  
> @@ -4664,11 +4672,13 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
>  
>  	amdgpu_vm_flush_entities(adev);
>  
> -	adev->in_suspend = true;
> +	WRITE_ONCE(adev->in_suspend, true);
>  
>  	if (amdgpu_sriov_vf(adev)) {
>  		if (!adev->in_runpm)
>  			amdgpu_amdkfd_suspend_process(adev);
> +		cancel_work_sync(&adev->virt.req_bad_pages_work);
> +		cancel_work_sync(&adev->virt.handle_bad_pages_work);
>  		amdgpu_virt_xchg_stop_work(adev);
>  		r = amdgpu_virt_request_full_gpu(adev, false);
>  		if (r)

If the IRQ path already cleared pending and queued the work,
cancel_work_sync() can drop that work while pending is already
false. Resume then sees nothing to replay, and the host will not
resend after the ACK. Do not clear pending in the IRQ when
scheduling; clear it only when the work actually starts. Then a
canceled queued work still leaves pending set for resume.

Also, request_full_gpu() failure returns here with in_suspend
still true. Later bad-page IRQs only set pending and never run.
Clear in_suspend (and decide on replay) on every exit path, not
only at the end of the function. The same applies to the early
returns in amdgpu_device_resume().

> @@ -4768,7 +4778,15 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
>  		}
>  	}
>  
> -	adev->in_suspend = adev->in_s0ix = adev->in_s3 = false;
> +	WRITE_ONCE(adev->in_suspend, false);
> +	if (amdgpu_sriov_vf(adev) && !READ_ONCE(adev->shutdown)) {
> +		if (xchg(&adev->virt.req_bad_pages_pending, false))
> +			schedule_work(&adev->virt.req_bad_pages_work);
> +		if (xchg(&adev->virt.handle_bad_pages_pending, false))
> +			schedule_work(&adev->virt.handle_bad_pages_work);
> +	}

Please do not schedule req and handle back-to-back. They are a
two-step handshake (ask host, then read PF2VF after READY), and
both only take a shared reset_domain read lock, so they can run
in parallel and handle can read the exchange while the host is
still filling it. On resume, replay only the request side; let a
later READY IRQ drive handle.


> +	adev->in_s0ix = false;
> +	adev->in_s3 = false;
>  
>  	return r;
>  }
> @@ -4909,7 +4927,13 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
>  	}
>  
>  	amdgpu_vram_mgr_clear_reset_blocks(adev);
> -	adev->in_suspend = false;
> +	WRITE_ONCE(adev->in_suspend, false);
> +	if (amdgpu_sriov_vf(adev) && !READ_ONCE(adev->shutdown)) {
> +		if (xchg(&adev->virt.req_bad_pages_pending, false))
> +			schedule_work(&adev->virt.req_bad_pages_work);
> +		if (xchg(&adev->virt.handle_bad_pages_pending, false))
> +			schedule_work(&adev->virt.handle_bad_pages_work);
> +	}
>  
>  	if (amdgpu_acpi_smart_shift_update(adev, AMDGPU_SS_DEV_D0))
>  		dev_warn(adev->dev, "smart shift update failed\n");
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> index 0af34b036..4f9bc9c70 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> @@ -602,24 +602,80 @@ static void amdgpu_virt_init_ras(struct amdgpu_device *adev)
>  	adev->virt.ras.cper_rptr = 0;
>  }
>  
> +static void amdgpu_virt_req_bad_pages_work(struct work_struct *work)
> +{
> +	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt,
> +						req_bad_pages_work);
> +	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device,
> +						  virt);
> +
> +	if (down_read_trylock(&adev->reset_domain->sem)) {
> +		if (READ_ONCE(adev->shutdown) ||
> +		    pci_dev_is_disconnected(adev->pdev))
> +			goto out_unlock;
> +		if (READ_ONCE(adev->in_suspend)) {
> +			WRITE_ONCE(virt->req_bad_pages_pending, true);
> +			smp_mb(); /* Order pending store before in_suspend re-check */
> +			if (READ_ONCE(adev->in_suspend) ||
> +			    !xchg(&virt->req_bad_pages_pending, false))
> +				goto out_unlock;
> +		}
> +		amdgpu_virt_xchg_stop_work(adev);
> +		amdgpu_virt_request_bad_pages(adev);
> +out_unlock:
> +		up_read(&adev->reset_domain->sem);
> +	}
> +}
> +
> +static void amdgpu_virt_handle_bad_pages_work(struct work_struct *work)
> +{
> +	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt,
> +						handle_bad_pages_work);
> +	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device,
> +						  virt);
> +
> +	if (down_read_trylock(&adev->reset_domain->sem)) {
> +		if (READ_ONCE(adev->shutdown) ||
> +		    pci_dev_is_disconnected(adev->pdev))
> +			goto out_unlock;
> +		if (READ_ONCE(adev->in_suspend)) {
> +			WRITE_ONCE(virt->handle_bad_pages_pending, true);
> +			smp_mb(); /* Order pending store before in_suspend re-check */
> +			if (READ_ONCE(adev->in_suspend) ||
> +			    !xchg(&virt->handle_bad_pages_pending, false))
> +				goto out_unlock;
> +		}
> +		amdgpu_virt_xchg_stop_work(adev);
> +		amdgpu_virt_xchg_start_work(adev);
> +out_unlock:
> +		up_read(&adev->reset_domain->sem);
> +	}
> +}
> +
>  void amdgpu_virt_init(struct amdgpu_device *adev)
>  {
>  	bool is_sriov = false;
>  	uint32_t reg = amdgpu_virt_init_detect_asic(adev);
>  
> +	/*
> +	 * Initialize SR-IOV exchange and bad-page work items once when a VF is
> +	 * detected, before early init or IRQ setup, so teardown can safely
> +	 * cancel them on any failure or unload path.
> +	 */
> +	if (amdgpu_sriov_vf(adev)) {
> +		INIT_DELAYED_WORK(&adev->virt.vf2pf_work,
> +				  amdgpu_virt_update_vf2pf_work_item);
> +		INIT_WORK(&adev->virt.req_bad_pages_work,
> +			  amdgpu_virt_req_bad_pages_work);
> +		INIT_WORK(&adev->virt.handle_bad_pages_work,
> +			  amdgpu_virt_handle_bad_pages_work);
> +	}
> +
>  	is_sriov = amdgpu_virt_init_req_data(adev, reg);
>  
>  	if (is_sriov) {
>  		amdgpu_virt_xchg_notify_region(adev);
>  		amdgpu_virt_init_ras(adev);
> -
> -		/*
> -		 * Initialize the vf2pf work here, before early init writes
> -		 * vf2pf_update_interval_ms, so a teardown after a failed init
> -		 * can cancel the work safely.
> -		 */
> -		INIT_DELAYED_WORK(&adev->virt.vf2pf_work,
> -				  amdgpu_virt_update_vf2pf_work_item);
>  	}
>  }
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
> index 7b0066758..942f094bb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
> @@ -319,6 +319,8 @@ struct amdgpu_virt {
>  	struct work_struct		flr_work;
>  	struct work_struct		req_bad_pages_work;
>  	struct work_struct		handle_bad_pages_work;
> +	bool				req_bad_pages_pending;
> +	bool				handle_bad_pages_pending;

Please do not use xchg() on bool. sparc64 and some ARM builds
have no 1-byte xchg and fail to link. Use atomic_t (or bits in
an unsigned long) instead.


>  
>  	struct amdgpu_mm_table		mm_table;
>  	const struct amdgpu_virt_ops	*ops;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
> index 26e6b1597..1f353ecd4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
> @@ -273,6 +273,9 @@ void amdgpu_virt_update_vf2pf_work_item(struct work_struct *work)
>  	struct amdgpu_device *adev = container_of(work, struct amdgpu_device, virt.vf2pf_work.work);
>  	int ret;
>  
> +	if (READ_ONCE(adev->shutdown) || pci_dev_is_disconnected(adev->pdev))
> +		return;
> +
>  	ret = amdgpu_virt_read_pf2vf_data(adev);
>  	if (ret) {
>  		adev->virt.vf2pf_update_retry_cnt++;
> @@ -382,11 +385,14 @@ void amdgpu_virt_read_pf2vf_data_early(struct amdgpu_device *adev)
>  
>  void amdgpu_virt_xchg_stop_work(struct amdgpu_device *adev)
>  {
> -	if (adev->virt.vf2pf_update_interval_ms != 0) {
> +	if (!amdgpu_sriov_vf(adev))
> +		return;
> +
> +	if (adev->virt.vf2pf_update_interval_ms != 0)
>  		dev_info(adev->dev, "clean up the vf2pf work item\n");
> -		cancel_delayed_work_sync(&adev->virt.vf2pf_work);
> -		adev->virt.vf2pf_update_interval_ms = 0;
> -	}
> +
> +	cancel_delayed_work_sync(&adev->virt.vf2pf_work);
> +	adev->virt.vf2pf_update_interval_ms = 0;
>  }
>  
>  static int amdgpu_virt_xchg_set_data_table_va(struct amdgpu_device *adev)
> @@ -468,6 +474,9 @@ int amdgpu_virt_xchg_start_work(struct amdgpu_device *adev)
>  {
>  	int r;
>  
> +	if (READ_ONCE(adev->shutdown) || pci_dev_is_disconnected(adev->pdev))
> +		return 0;
> +
>  	r = amdgpu_virt_exchange_data(adev);
>  	if (r)
>  		return r;
> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> index 77c911965..fd5cb4875 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> @@ -316,37 +316,6 @@ static void xgpu_ai_mailbox_flr_work(struct work_struct *work)
>  	}
>  }
>  
> -static void xgpu_ai_mailbox_req_bad_pages_work(struct work_struct *work)
> -{
> -	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt, req_bad_pages_work);
> -	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device, virt);
> -
> -	if (down_read_trylock(&adev->reset_domain->sem)) {
> -		amdgpu_virt_xchg_stop_work(adev);
> -		amdgpu_virt_request_bad_pages(adev);
> -		up_read(&adev->reset_domain->sem);
> -	}
> -}
> -
> -/**
> - * xgpu_ai_mailbox_handle_bad_pages_work - Reinitialize the data exchange region to get fresh bad page information
> - * @work: pointer to the work_struct
> - *
> - * This work handler is triggered when bad pages are ready, and it reinitializes
> - * the data exchange region to retrieve updated bad page information from the host.
> - */
> -static void xgpu_ai_mailbox_handle_bad_pages_work(struct work_struct *work)
> -{
> -	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt, handle_bad_pages_work);
> -	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device, virt);
> -
> -	if (down_read_trylock(&adev->reset_domain->sem)) {
> -		amdgpu_virt_xchg_stop_work(adev);
> -		amdgpu_virt_xchg_start_work(adev);
> -		up_read(&adev->reset_domain->sem);
> -	}
> -}
> -
>  static int xgpu_ai_set_mailbox_rcv_irq(struct amdgpu_device *adev,
>  				       struct amdgpu_irq_src *src,
>  				       unsigned type,
> @@ -370,13 +339,23 @@ static int xgpu_ai_mailbox_rcv_irq(struct amdgpu_device *adev,
>  	switch (event) {
>  	case IDH_RAS_BAD_PAGES_READY:
>  		xgpu_ai_mailbox_send_ack(adev);
> -		if (amdgpu_sriov_runtime(adev))
> -			schedule_work(&adev->virt.handle_bad_pages_work);
> +		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
> +			WRITE_ONCE(adev->virt.handle_bad_pages_pending, true);
> +			smp_mb(); /* Order pending store before in_suspend re-check */
> +			if (!READ_ONCE(adev->in_suspend) &&
> +			    xchg(&adev->virt.handle_bad_pages_pending, false))
> +				schedule_work(&adev->virt.handle_bad_pages_work);
> +		}
>  		break;
>  	case IDH_RAS_BAD_PAGES_NOTIFICATION:
>  		xgpu_ai_mailbox_send_ack(adev);
> -		if (amdgpu_sriov_runtime(adev))
> -			schedule_work(&adev->virt.req_bad_pages_work);
> +		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
> +			WRITE_ONCE(adev->virt.req_bad_pages_pending, true);
> +			smp_mb(); /* Order pending store before in_suspend re-check */
> +			if (!READ_ONCE(adev->in_suspend) &&
> +			    xchg(&adev->virt.req_bad_pages_pending, false))
> +				schedule_work(&adev->virt.req_bad_pages_work);
> +		}

The !in_suspend check here is only a snapshot. Suspend can set
in_suspend and cancel_work_sync() immediately afterwards. There
is no lock shared between this IRQ path and
amdgpu_device_suspend() today (reset_domain is only taken in the
workers). A lockless in_suspend sample cannot make "schedule now"
safe; pending must still mean "work not done yet" across that
race, which is why clearing it before schedule_work() is wrong.

Same pattern in the READY path above and in mxgpu_nv.c.

Best Wishes,
Emily Deng.

>  		break;
>  	case IDH_UNRECOV_ERR_NOTIFICATION:
>  		xgpu_ai_mailbox_send_ack(adev);
> @@ -461,8 +440,6 @@ int xgpu_ai_mailbox_get_irq(struct amdgpu_device *adev)
>  	}
>  
>  	INIT_WORK(&adev->virt.flr_work, xgpu_ai_mailbox_flr_work);
> -	INIT_WORK(&adev->virt.req_bad_pages_work, xgpu_ai_mailbox_req_bad_pages_work);
> -	INIT_WORK(&adev->virt.handle_bad_pages_work, xgpu_ai_mailbox_handle_bad_pages_work);
>  
>  	return 0;
>  }
> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> index f1db943db..0cdca2ff5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> @@ -462,37 +462,6 @@ static void xgpu_nv_mailbox_flr_work(struct work_struct *work)
>  	}
>  }
>  
> -static void xgpu_nv_mailbox_req_bad_pages_work(struct work_struct *work)
> -{
> -	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt, req_bad_pages_work);
> -	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device, virt);
> -
> -	if (down_read_trylock(&adev->reset_domain->sem)) {
> -		amdgpu_virt_xchg_stop_work(adev);
> -		amdgpu_virt_request_bad_pages(adev);
> -		up_read(&adev->reset_domain->sem);
> -	}
> -}
> -
> -/**
> - * xgpu_nv_mailbox_handle_bad_pages_work - Reinitialize the data exchange region to get fresh bad page information
> - * @work: pointer to the work_struct
> - *
> - * This work handler is triggered when bad pages are ready, and it reinitializes
> - * the data exchange region to retrieve updated bad page information from the host.
> - */
> -static void xgpu_nv_mailbox_handle_bad_pages_work(struct work_struct *work)
> -{
> -	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt, handle_bad_pages_work);
> -	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device, virt);
> -
> -	if (down_read_trylock(&adev->reset_domain->sem)) {
> -		amdgpu_virt_xchg_stop_work(adev);
> -		amdgpu_virt_xchg_start_work(adev);
> -		up_read(&adev->reset_domain->sem);
> -	}
> -}
> -
>  static int xgpu_nv_set_mailbox_rcv_irq(struct amdgpu_device *adev,
>  				       struct amdgpu_irq_src *src,
>  				       unsigned type,
> @@ -519,13 +488,23 @@ static int xgpu_nv_mailbox_rcv_irq(struct amdgpu_device *adev,
>  	switch (event) {
>  	case IDH_RAS_BAD_PAGES_READY:
>  		xgpu_nv_mailbox_send_ack(adev);
> -		if (amdgpu_sriov_runtime(adev))
> -			schedule_work(&adev->virt.handle_bad_pages_work);
> +		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
> +			WRITE_ONCE(adev->virt.handle_bad_pages_pending, true);
> +			smp_mb(); /* Order pending store before in_suspend re-check */
> +			if (!READ_ONCE(adev->in_suspend) &&
> +			    xchg(&adev->virt.handle_bad_pages_pending, false))
> +				schedule_work(&adev->virt.handle_bad_pages_work);
> +		}
>  		break;
>  	case IDH_RAS_BAD_PAGES_NOTIFICATION:
>  		xgpu_nv_mailbox_send_ack(adev);
> -		if (amdgpu_sriov_runtime(adev))
> -			schedule_work(&adev->virt.req_bad_pages_work);
> +		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
> +			WRITE_ONCE(adev->virt.req_bad_pages_pending, true);
> +			smp_mb(); /* Order pending store before in_suspend re-check */
> +			if (!READ_ONCE(adev->in_suspend) &&
> +			    xchg(&adev->virt.req_bad_pages_pending, false))
> +				schedule_work(&adev->virt.req_bad_pages_work);
> +		}
>  		break;
>  	case IDH_UNRECOV_ERR_NOTIFICATION:
>  		xgpu_nv_mailbox_send_ack(adev);
> @@ -607,8 +586,6 @@ int xgpu_nv_mailbox_get_irq(struct amdgpu_device *adev)
>  	}
>  
>  	INIT_WORK(&adev->virt.flr_work, xgpu_nv_mailbox_flr_work);
> -	INIT_WORK(&adev->virt.req_bad_pages_work, xgpu_nv_mailbox_req_bad_pages_work);
> -	INIT_WORK(&adev->virt.handle_bad_pages_work, xgpu_nv_mailbox_handle_bad_pages_work);
>  
>  	return 0;
>  }
> -- 
> 2.43.0
> 
