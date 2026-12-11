Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B090B606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 10:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2dAoXrdF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BF961132E1;
	Fri, 11 Dec 2026 10:36:14 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011000.outbound.protection.outlook.com [40.107.208.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE008113258
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 10:36:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CPcRgOlVNmlVE6ND9SZpI1aTq1uJ3LlU4LQQcM3AaK8frIiDZy+UdQzk1bgTX/LzSdry5w90Y2UYBiKzgNd87iDjXyviQoeBuieGEWb9B5gOYo151D7g6DUZdwqdkpBefrVOXOQPwlmzdyjzv9PWEr6lIVBYq6tyAwe+elInKiHKLCvSBcQrkyoT7e4e5+sz2UwXiQDO51cApj6h4Fe184fTqBmLvRQUT7LlhXxV+kTXT0DQCVmLY/4r63EbE7jQ3myamrVqesDbO09r57SU/8P3qnSSteLj4/E8lbXn0oEe0IjCNN7gOA2sWsCN+RaARqOoL2bcYZgrlMVlxAk7IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tzm3hdR5axpAC9i2DtjCE2lfLEMKs5oGfjdwBT+xSMI=;
 b=tbPhEEyCXlrSNl/khlQXqCB/g45yLURZmz+hJ/jssa5kffz6W5LUNA0a3v+ERNGE9NUCYtfIdODyxO5QXyBQHM7OlxwpzJNYXBjevt1xuftFilsSxT2aBtFUfjl7h2sQGXP+4Svk+wclBeKGAZjjnsU9zV1+aWpbsJ6BDQMzhmwu9qG+b/zlD6xSR3RzvAJnbeG/EasBKI/LdIfBtWQdNsOyd3XM2bgxNlTup6W9jhBBZip2t0n0tsX7YXAky7GFnfsdtDauCNTbK7Pz94nIVqkqoiDl5ZT5XSHq9/FcLmKvZLu6umPYzUkxOPPld7K09o/VcKBo3kIOr+uX8Y+RXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tzm3hdR5axpAC9i2DtjCE2lfLEMKs5oGfjdwBT+xSMI=;
 b=2dAoXrdFf3AY93tCOpYyvd1qANrzFl5xvrxD0jR/XbQyXX+KrvkjFv8xpRzrT4U9VYDs1uOxyelbc39GHhExF08m+RdXL9/nV1eXr63LBnURfqtG/X/4kSTxoS1yEKHY23+mit1HA/7Adlkdnx3tXnMaKTa7kZYa+FteSsjwwLI=
Received: from CH0PR03CA0298.namprd03.prod.outlook.com (2603:10b6:610:e6::33)
 by SA1PR12MB6895.namprd12.prod.outlook.com (2603:10b6:806:24e::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 10:36:03 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:e6:cafe::3d) by CH0PR03CA0298.outlook.office365.com
 (2603:10b6:610:e6::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 10:36:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 10:36:01 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:36:01 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:36:01 -0600
Received: from [10.66.17.48] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 04:36:00 -0600
Message-ID: <591c66b5-75f1-46b7-9a66-03377e7096df@amd.com>
Date: Fri, 11 Dec 2026 18:35:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 04/34] drm/amd/sriov: block PF host user submissions
To: Emily Deng <Emily.Deng@amd.com>, <amd-gfx@lists.freedesktop.org>,
 <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
 <3fdc308014aac70954f5d14e2b1afa52719630d7.1796380206.git.Emily.Deng@amd.com>
Content-Language: en-US
From: "Chang, HaiJun" <haijun.chang@amd.com>
In-Reply-To: <3fdc308014aac70954f5d14e2b1afa52719630d7.1796380206.git.Emily.Deng@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|SA1PR12MB6895:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e9d2d5c-45d5-4a22-2b9c-08df57728d56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: issQQbAfIAB/ToTcbYwIQEyGv88X5t+coGs0D0iVNmj0pcbX8jcXTQPXOLegpQDAfYuVNBAunLUFwkykpzU7p7XIK5ikKTlJOHX+EZua2fEiLHCZMDrRZJ8V1ruxYniOviDQf9SMr62XlaObXRHSn/StGikheZT0zgSABXghKUoDawPAHBl4S57ohwFMdhn4LjftwMLv5tw7hXqP9PRpfgK8NUwyKBRBIXlGpNeRDoejREr7wXRAVmWo9d0n4QdcmB4bxfj41bITf9Lm7LQ+WaVd2WQeWdOgwD0OlOFQxeVj4R1VZ/r93FjgQbsLqEGkQkANIEpeIBtY5lpxxAk3AVkYokL+E/ZPpm6JuPN+52T0GpCS7Bu09x83+oiEPntBFiKf6HNFdT5H+S+8q2E1y0glGg3YFgGL10CZjN8WbAuV4UuhX1vx/NAYYxNP0DtNykuSdxNhISe6TpWutjWzdqXRejmj/ft3aZCCxP3Ey8hYBjShfuQPaGhfd2mOHDEZhCM1ANHvqs8TIZ2yVN3GCM92JaTS55qljRr82a5YdZgOfbC7n/2jcF2qS64ZT0OI1UiTSTOdg9moDU84UdGh8b3LYdTxj47RCgs+ZzMBUfUcS67pCsw+xsiLfTOa1f+miRtFgNKx9LgiL9u3UaT7djGjU6kSiydV5j9oVcXwSvhAwlCuGckLHRS6SmhV4N6vbpn8EM6Ivc5JrqtWhncuig==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cquQpc7orGfxnHBm5fOOlbaMKcVHaCpySrr1de8dSxe44Cx1x8LUWBkiQ00ATLzDbV5xS1Rhj+zCVKT5hVPFhXJU20NeaFEKpGekiliYqp9MoxeB3siU5DKq6UHy2wUyHY+9sZevm80KbYaYamqFC+sotX91V5463Q+Vl1AS75IkwMySZtDx6XKO8mtUhjiqtVn0JCi5gDU6hwgQqqLLShvQJQ6ECc0a3IIe2ZtdYYBYE1wEBirGJbw+zhfurdgSRuhVmZDFcZT92O/sjVYAfMSVJkOk9648vF6BofjrxhESzda52lwiQxeSUelV9WI9rlzdHvsX6YyuynoWkCPenzR38rRoMHiqP8sRB3CTTNi//V+6JvWA+QoZeJDjf746YAqfBuojTIEU//ENnPJ8kSJCZ4UokAX6N7qDCrvxujL7eX/Mn2UOWSUgKNbH4V68
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:36:01.8238 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e9d2d5c-45d5-4a22-2b9c-08df57728d56
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6895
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:52 PM, Emily Deng wrote:
> Reject GEM mmap and non-query DRM ioctls on SR-IOV PF, skip user queue
> resume on release, and block user submissions on graphics rings and MES
> user queues while allowing device info queries.
> 
> Signed-off-by: Emily Deng <Emily.Deng@amd.com>
> Acked-by: Alex Deucher <alexander.deucher@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   | 45 ++++++++++++++++++++++-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c   | 22 ++++++++++-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c |  3 ++
>   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c    | 10 +++++
>   drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c    |  5 +++
>   5 files changed, 82 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> index 9bc3ea9896d7..44535670b78e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -28,6 +28,7 @@
>   #include <drm/drm_fbdev_ttm.h>
>   #include <drm/drm_gem.h>
>   #include <drm/drm_gem_ttm_helper.h>
> +#include <drm/drm_ioctl.h>
>   #include <drm/drm_managed.h>
>   #include <drm/drm_probe_helper.h>
>   #include <drm/drm_vblank.h>
> @@ -3024,8 +3025,12 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
>   	struct drm_file *file_priv = filp->private_data;
>   	struct amdgpu_fpriv *fpriv = file_priv->driver_priv;
>   	struct drm_device *dev = file_priv->minor->dev;
> +	struct amdgpu_device *adev = drm_to_adev(dev);
>   	int idx;
>   
> +	if (fpriv && amdgpu_sriov_pf(adev))
> +		return drm_release(inode, filp);
> +
>   	if (fpriv && drm_dev_enter(dev, &idx)) {
>   		amdgpu_evf_mgr_shutdown(&fpriv->evf_mgr);
>   		amdgpu_userq_mgr_cancel_resume(&fpriv->userq_mgr);
> @@ -3038,14 +3043,47 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
>   	return drm_release(inode, filp);
>   }
>   
> +static int amdgpu_mmap(struct file *filp, struct vm_area_struct *vma)
> +{
> +	struct drm_file *file_priv = filp->private_data;
> +	struct drm_device *dev = file_priv->minor->dev;
> +	struct amdgpu_device *adev = drm_to_adev(dev);
> +
> +	if (amdgpu_sriov_pf(adev))
> +		return -EOPNOTSUPP;
> +
> +	return drm_gem_mmap(filp, vma);
> +}
> +
> +static bool amdgpu_drm_ioctl_allowed_on_sriov_pf(unsigned int nr)
> +{
> +	if (nr < DRM_COMMAND_BASE)
> +		return true;
> +
> +	switch (nr - DRM_COMMAND_BASE) {
> +	case DRM_AMDGPU_INFO:
> +		return true;
> +	default:
> +		return false;
> +	}
> +}
> +
>   long amdgpu_drm_ioctl(struct file *filp,
>   		      unsigned int cmd, unsigned long arg)
>   {
>   	struct drm_file *file_priv = filp->private_data;
>   	struct drm_device *dev;
> +	struct amdgpu_device *adev;
> +	unsigned int nr = DRM_IOCTL_NR(cmd);
>   	long ret;
>   
>   	dev = file_priv->minor->dev;
> +	adev = drm_to_adev(dev);
> +
> +	if (amdgpu_sriov_pf(adev) &&
> +	    !amdgpu_drm_ioctl_allowed_on_sriov_pf(nr))
> +		return -EOPNOTSUPP;
> +
>   	ret = pm_runtime_get_sync(dev->dev);
>   	if (ret < 0)
>   		goto out;
> @@ -3076,8 +3114,13 @@ static int amdgpu_flush(struct file *f, fl_owner_t id)
>   {
>   	struct drm_file *file_priv = f->private_data;
>   	struct amdgpu_fpriv *fpriv = file_priv->driver_priv;
> +	struct drm_device *dev = file_priv->minor->dev;
> +	struct amdgpu_device *adev = drm_to_adev(dev);
>   	long timeout = MAX_WAIT_SCHED_ENTITY_Q_EMPTY;
>   
> +	if (!fpriv || amdgpu_sriov_pf(adev))
> +		return 0;
> +
>   	timeout = amdgpu_ctx_mgr_entity_flush(&fpriv->ctx_mgr, timeout);
>   	timeout = amdgpu_vm_wait_idle(&fpriv->vm, timeout);
>   
> @@ -3090,7 +3133,7 @@ static const struct file_operations amdgpu_driver_kms_fops = {
>   	.flush = amdgpu_flush,
>   	.release = amdgpu_drm_release,
>   	.unlocked_ioctl = amdgpu_drm_ioctl,
> -	.mmap = drm_gem_mmap,
> +	.mmap = amdgpu_mmap,
>   	.poll = drm_poll,
>   	.read = drm_read,
>   #ifdef CONFIG_COMPAT
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> index 75cbe0d90bd1..4474d096f557 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> @@ -1409,6 +1409,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
>   		struct drm_amdgpu_info_gpuvm_fault gpuvm_fault;
>   		unsigned long flags;
>   
> +		if (amdgpu_sriov_pf(adev))
> +			return -EOPNOTSUPP;
> +
>   		if (!vm)
>   			return -EINVAL;
>   
> @@ -1426,6 +1429,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
>   	case AMDGPU_INFO_UQ_FW_AREAS: {
>   		struct drm_amdgpu_info_uq_metadata meta_info = {};
>   
> +		if (amdgpu_sriov_pf(adev))
> +			return -EOPNOTSUPP;
> +
>   		switch (info->query_hw_ip.type) {
>   		case AMDGPU_HW_IP_GFX:
>   			ret = amdgpu_userq_metadata_info_gfx(adev, info, &meta_info.gfx);
> @@ -1505,8 +1511,9 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
>   	struct drm_exec exec;
>   	int r, pasid = 0;
>   
> -	/* Ensure IB tests are run on ring */
> -	flush_delayed_work(&adev->delayed_init_work);
> +	/* Ensure IB tests are run on ring for files that can submit work. */
> +	if (!amdgpu_sriov_pf(adev))
> +		flush_delayed_work(&adev->delayed_init_work);
>   
>   
>   	if (amdgpu_ras_intr_triggered()) {
> @@ -1530,6 +1537,11 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
>   	if (r)
>   		goto error_pasid;
>   
> +	if (amdgpu_sriov_pf(adev)) {
> +		file_priv->driver_priv = fpriv;
> +		goto out_suspend;
> +	}
> +
>   	amdgpu_debugfs_vm_init(file_priv);
>   
>   	r = amdgpu_vm_init(adev, &fpriv->vm, fpriv->xcp_id);
> @@ -1627,6 +1639,12 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
>   	if (!fpriv)
>   		return;
>   
> +	if (amdgpu_sriov_pf(adev)) {
> +		kfree(fpriv);
> +		file_priv->driver_priv = NULL;
> +		return;
> +	}
> +
>   	pm_runtime_get_sync(dev->dev);
>   
>   	if (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_UVD) != NULL)
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> index 902be400d2b7..a8ef904d3362 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -42,6 +42,9 @@ u32 amdgpu_userq_get_supported_ip_mask(struct amdgpu_device *adev)
>   	int i;
>   	u32 userq_ip_mask = 0;
>   
> +	if (amdgpu_sriov_pf(adev))
> +		return 0;
> +
>   	for (i = 0; i < AMDGPU_HW_IP_NUM; i++) {
>   		if (adev->userq_funcs[i])
>   			userq_ip_mask |= (1 << i);
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> index 8cf8d944492a..488cf0ce81be 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -1002,6 +1002,10 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_device *adev, int ring_id,
>   			     AMDGPU_RING_PRIO_DEFAULT, NULL);
>   	if (r)
>   		return r;
> +
> +	if (amdgpu_sriov_pf(adev))
> +		ring->no_user_submission = true;
ip specific checks for user submission are not ideal.
> +
>   	return 0;
>   }
>   
> @@ -1039,6 +1043,9 @@ static int gfx_v13_0_compute_ring_init(struct amdgpu_device *adev, int ring_id,
>   	if (r)
>   		return r;
>   
> +	if (amdgpu_sriov_pf(adev))
> +		ring->no_user_submission = true;
> +
>   	return 0;
>   }
>   
> @@ -3854,6 +3861,9 @@ static int gfx_v13_0_early_init(struct amdgpu_ip_block *ip_block)
>   		break;
>   	}
>   
> +	if (amdgpu_sriov_pf(adev))
> +		adev->gfx.disable_uq = true;
> +
>   	adev->gfx.funcs = &gfx_v13_0_gfx_funcs;
>   
>   	if (adev->gfx.disable_kq) {
> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> index 58b85fbba2ca..8794c36fc858 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> @@ -1287,6 +1287,11 @@ static int sdma_v8_0_early_init(struct amdgpu_ip_block *ip_block)
>   		break;
>   	}
>   
> +	if (amdgpu_sriov_pf(adev)) {
> +		adev->sdma.no_user_submission = true;
> +		adev->sdma.disable_uq = true;
> +	}
> +
>   	r = amdgpu_sdma_init_microcode(adev, 0, true);
>   	if (r) {
>   		DRM_ERROR("Failed to init sdma firmware!\n");

