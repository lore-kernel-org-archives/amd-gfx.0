Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C23606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 11:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Akav7uJY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AB9710E6FD;
	Thu, 10 Dec 2026 11:12:45 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012020.outbound.protection.outlook.com
 [40.93.195.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1634510E6FD
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 11:12:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FURTLHPfjkOYkWHb7dfrlXvWREQYq++5PhbV0Z8tiwZ4UI6p22TW2tK7aL1vwWZCEhRK2s9FT/fVf6Xxy4AcWl+46bkhyTua52pT152M6yUKZIvetODlnWkwbP5CiPEeuF0aCZqyNGoAIKRaqX0XABIlpMm2jDj4BJVMqOjIMEj6EJcItYoXrBOceRIVSG03P6XnXigZ6bX8xhXPfTqJy9JTVNBhz2MWZ25VkrM+Kh+GFB6b6807iwYPT8BA5LkEzm4t7LLIt0y35a5Mq4vtXHe58wFcdlX/CPnwwb4yRe8lAPyr8YdPPAVXOimFRLy6AXM86/mj8igw2Nf1BuvfDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B1MPakkca6FLiO+ykJ6bdfb/OdhmhuktrvuJLdytM80=;
 b=nCs6AccNK21Vogr7Tg1SdSEIXopmj13qF+3gpAkaG0ZHP/vmMuJ1wFMhq/9gHeYS4IMQbgspIfw5tRdU1jitQbB98oMi8m9Ob2uuACyc5qJxOyIZ7poGUSw61VZTS5xun/tEfDh3eSZwZch2jNmlow+SS4c1bdJoGy9+sLUQcqUEKTgpKkgWOH8oKKfT4g4C8XZT35DthdUICqMvICe+06hPs8m56fCZu0XTA2d7Smn+PSzlCLb1t4d/Au9ADyN3ZEaUCEhH6TqSKnn7K6H1iWrV8OYhXSCtj/UjZk1xzlvFopUYq2FeAn5RGJX2RlfLyKoP/WeOnZurOMEC7MYq2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B1MPakkca6FLiO+ykJ6bdfb/OdhmhuktrvuJLdytM80=;
 b=Akav7uJYOV9jyOhBLGP6Rw5HeAzG0dkNDABRAC7xNpGDK9brSxhc3IuQevW+FtvPpsAMSTlD/On0euOs3nYHq+GeSze874OLrwt+ZHnLu/F4emguzIvygw1Z76Q1PKKer5YqRhSJHWt6AgtDfQSPKlZRnZo/6e2CeCUd89Ydksw=
Received: from CH0PR03CA0212.namprd03.prod.outlook.com (2603:10b6:610:e7::7)
 by IA0PR12MB8303.namprd12.prod.outlook.com (2603:10b6:208:3de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:12:33 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:e7:cafe::77) by CH0PR03CA0212.outlook.office365.com
 (2603:10b6:610:e7::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 11:12:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Thu, 10 Dec 2026 11:12:31 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:12:31 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:12:31 -0600
Received: from [10.66.17.48] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 05:12:30 -0600
Message-ID: <d8cf123d-abfd-4dd1-af1f-f15c0650c96b@amd.com>
Date: Thu, 10 Dec 2026 19:12:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 02/34] drm/amd/sriov: add PF host boot parameters
To: Emily Deng <Emily.Deng@amd.com>, <amd-gfx@lists.freedesktop.org>,
 <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
 <887803dfa9baaea49ce31e6acf4810ea0e9cfcf6.1796380206.git.Emily.Deng@amd.com>
Content-Language: en-US
From: "Chang, HaiJun" <hachang@amd.com>
In-Reply-To: <887803dfa9baaea49ce31e6acf4810ea0e9cfcf6.1796380206.git.Emily.Deng@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|IA0PR12MB8303:EE_
X-MS-Office365-Filtering-Correlation-Id: 163a828b-4442-433a-de51-08df56ae7c5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|4143699003|6133799003|22082099003|18002099003|3023799007|260925021911599003|260925021311599003|260925022911599003|56012099006|261026140227099003|261022075727099003|10067099003|261009223027099003|261026121527099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: zVjcIFONZXtmCRfLvjHlbQ7FPDYn10AffBCxlJVbxuE7IYNX5qib1Jz67lpCMLlrS8VWV9HYP2UcQKkou8Zm9tFI7cPjsXsxS9n5XeBAyCBls7x3Mk7iQYYqPzehqbIZbPV1XkwLNDo7SayczzB9vnkQRnUwTVyVATGCa2bR1KrGKQQuQ/yUFIy+iEG9fee/7BCb5EUb3x/RmbWd2J5ozFGczlIExl2hOh6njSoEpLUNbWEi58da6tNSlq8mn035PuzeiTKRHbiFuXoV0PnKypn3vA6HYI4g7frRhCKw4cfkVAINLQeVXm1CjtqgCfZ+jzRqBK+FV2lCuSoNDbgFqCUuuTgOnkyXCtg9kBMmwTpqaO00z4QCvb1Ftl778FYY1TuUFCEZ+cIbm3ddUjcpgxYXDlraULIq6m1QUmOEUBT4MG6NOwi2FQiqXGVimx4blRqE/DD3MqD0AMeSlVJDpyf2vHYaKoXATCkZbFwor2q+2SsJoBt5FqHJRiPc7w0iC9DGVJadKyp1zeKfpakSoO/SRuE9bynV1rv9/XBrNpm+RHxzzPDu6dEKVIe2AfbJaBbb6Dxs4vI927ij+aShesdvkWgd+pgquJVR1PHi2BOJLavZ8oBfOH4088hCwxXmeAjbuOSsOx5ICZVKBsymHzCwjlpbuUzcm34ygYBBh9DAvuN0r8LThXEFIDM5YEdOU4CY69eNt7MlAdBjBAAv8g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261026140227099003)(261022075727099003)(10067099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: t6o1pb/1Q+WXix3avjUlSxpGGDEv9hxuxSCoRtEs88uEPMvJjGOPO7zNNiciRFoi7owGspy4HVqYDQNCNLsKbaNpGVewGJodjorSWXrtMewrnXEIc7A3oA6xxxwyQBqf//Ec0HXnc3LXOJ6QQjGLPe1+L2QtVHTf9JurgKZ3jBow7EsI5lieRsEm9hfwv1egJNNR23M9sx4RoJGKyN85JQwPidSLbhOiR1Ap5zU05GOJvKk4DLQMuIIksj94ge6Sq4fsqqJYMfsnekgBbsY5eJcX93cMhXKOS2ng0O5dAfNHmvtoTKPA1f5+rfIKDhFr2B98LLgUyLI6PuDNw4/F76494JhAoTIAXYZMhOVPPLeY/ppeHHk00LX2Ggmw2y/iE1fcInMpmkXQgnzTr03vC2iRIsWpJyvEbEjXAWpnUuvU8wFbjL/8l0yGR1pPk9Px
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:12:31.9397 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 163a828b-4442-433a-de51-08df56ae7c5a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8303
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
> Parse the enabled VF count from module parameters and store it on the
> device so SR-IOV PF host initialization can replace bare-metal setup.
> 
> Signed-off-by: Emily Deng <Emily.Deng@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu.h           |  7 ++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |  3 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       | 15 ++++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 88 +++++++++++++++++++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h      |  5 ++
>   5 files changed, 118 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index 1ef0d1ef8c18..78456a6bdb33 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -117,6 +117,7 @@
>   #include "amdgpu_sa.h"
>   #include "amdgpu_acpi.h"
>   #include "amdgpu_ualink.h"
> +struct amdgpu_sriov;
>   #if defined(CONFIG_DRM_AMD_ISP)
>   #include "amdgpu_isp.h"
>   #endif
> @@ -267,6 +268,7 @@ extern int amdgpu_wbrf;
>   extern int amdgpu_user_queue;
>   extern int amdgpu_ptl;
>   extern char *amdgpu_ptl_format;
> +extern char *amdgpu_sriov_numvfs;
>   
>   extern uint amdgpu_hdmi_hpd_debounce_delay_ms;
>   
> @@ -983,6 +985,10 @@ struct amdgpu_device {
>   
>   	struct amdgpu_uma_carveout_info uma_info;
>   
> +	/* SR-IOV PF host */
> +	unsigned int			num_vfs;
> +	struct amdgpu_sriov		*sriov;
> +
>   	/* KFD
>   	 * Must be last --ends in a flexible-array member.
>   	 */
> @@ -1203,6 +1209,7 @@ int emu_soc_asic_init(struct amdgpu_device *adev);
>   
>   /* Common functions */
>   bool amdgpu_device_has_job_running(struct amdgpu_device *adev);
> +int amdgpu_device_wait_for_ring_idle(struct amdgpu_device *adev);
>   bool amdgpu_device_should_recover_gpu(struct amdgpu_device *adev);
>   int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
>   			      struct amdgpu_job *job,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> index fa734ace703b..8a056d236c5a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -3742,6 +3742,9 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
>   	}
>   
>   	amdgpu_discovery_init_soc_config(adev);
> +
> +	amdgpu_parse_sriov_host_params(adev);
> +
>   	amdgpu_discovery_sysfs_init(adev);
>   
>   	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> index d6077945ebf1..9bc3ea9896d7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -253,6 +253,7 @@ int amdgpu_user_queue = -1;
>   uint amdgpu_hdmi_hpd_debounce_delay_ms;
>   int amdgpu_ptl = -1; /* auto */
>   char *amdgpu_ptl_format;
> +char *amdgpu_sriov_numvfs;
>   
>   DECLARE_DYNDBG_CLASSMAP(drm_debug_classes, DD_CLASS_TYPE_DISJOINT_BITS, 0,
>   			"DRM_UT_CORE",
> @@ -549,6 +550,16 @@ MODULE_PARM_DESC(virtual_display,
>   		 "Enable virtual display feature (the virtual_display will be set like xxxx:xx:xx.x,x;xxxx:xx:xx.x,x)");
>   module_param_named(virtual_display, amdgpu_virtual_display, charp, 0444);
>   
> +/**
> + * DOC: sriov_numvfs (charp)
> + * Set the number of SR-IOV VFs to enable during PF driver initialization.
> + * The parameter accepts N, all,N, or xxxx:xx:xx.x,N;xxxx:xx:xx.x,N. Bare N is
> + * treated as all,N. The default is NULL, which keeps the existing non-PF-host path.
> + */
> +MODULE_PARM_DESC(sriov_numvfs,
> +		 "Number of SR-IOV VFs at PF boot time (format: N, all,N, or xxxx:xx:xx.x,N;xxxx:xx:xx.x,N)");
> +module_param_named(sriov_numvfs, amdgpu_sriov_numvfs, charp, 0444);
> +
>   /**
>    * DOC: lbpw (int)
>    * Override Load Balancing Per Watt (LBPW) support (1 = enable, 0 = disable). The default is -1 (auto, enabled).
> @@ -2421,6 +2432,10 @@ static int amdgpu_pci_probe(struct pci_dev *pdev,
>   	unsigned long flags = ent->driver_data;
>   	int ret, retry = 0, i;
>   
> +	if (pdev->is_virtfn && amdgpu_sriov_numvfs) {
> +		return -ENODEV;
The change will always reject VF probing on host os, regardless of the 
sriov_drivers_autoprobe setting. sriov_drivers_autoprobe won't work any 
more.
> +	}
> +
>   	if ((pdev->class >> 8) == PCI_CLASS_DISPLAY_VGA ||
>   	    (pdev->class >> 8) == PCI_CLASS_DISPLAY_OTHER) {
>   		if (drm_firmware_drivers_only() && amdgpu_modeset == -1)
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> index 0af34b036ca8..608ca03b2d7b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> @@ -70,6 +70,94 @@ void amdgpu_virt_init_setting(struct amdgpu_device *adev)
>   		amdgpu_num_kcq = 2;
>   }
>   
> +bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev)
> +{
> +	int total_vfs;
> +
> +	if (amdgpu_sriov_vf(adev))
> +		return false;
> +
> +	if (!pci_find_ext_capability(adev->pdev, PCI_EXT_CAP_ID_SRIOV))
> +		return false;
> +
> +	total_vfs = pci_sriov_get_totalvfs(adev->pdev);
> +	if (total_vfs <= 0)
> +		return false;
> +
> +	switch (adev->asic_type) {
> +	case CHIP_IP_DISCOVERY:
> +		return amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(13, 0, 1);
> +	default:
> +		return false;
> +	}
> +}
> +
> +void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
> +{
> +	const char *pci_address_name = pci_name(adev->pdev);
> +	char *params, *params_tmp, *entry, *pci_name_entry, *num_vfs_entry;
> +	int total_vfs;
> +	long num_vfs;
> +	int r;
> +
> +	if (!amdgpu_sriov_numvfs)
> +		return;
> +
> +	params = kstrdup(amdgpu_sriov_numvfs, GFP_KERNEL);
> +	if (!params)
> +		return;
> +
> +	params_tmp = params;
> +	while ((entry = strsep(&params_tmp, ";"))) {
> +		pci_name_entry = strsep(&entry, ",");
> +		if (!pci_name_entry)
> +			continue;
> +
> +		if (entry) {
> +			if (strcmp("all", pci_name_entry) &&
> +			    strcmp(pci_address_name, pci_name_entry))
The per-device parameter parsing logic is similar as virtual display. 
Suggest to make a common helper function to avoid code duplication.
> +				continue;
> +			num_vfs_entry = entry;
> +		} else {
> +			num_vfs_entry = pci_name_entry;
> +		}
> +
> +		r = kstrtol(num_vfs_entry, 10, &num_vfs);
> +		if (r || num_vfs <= 0) {
> +			dev_warn(adev->dev,
> +				 "ignoring invalid sriov_numvfs entry '%s'\n",
> +				 num_vfs_entry);
> +			break;
> +		}
> +
> +		if (!amdgpu_sriov_pf_supported(adev)) {
Check SR-IOV capability before parsing the parameter.
> +			dev_warn(adev->dev,
> +				 "SR-IOV PF host is not supported on this device\n");
> +			break;
> +		}
> +
> +		total_vfs = pci_sriov_get_totalvfs(adev->pdev);
> +		if (total_vfs <= 0) {
> +			dev_warn(adev->dev,
> +				 "sriov_numvfs requested but device has no SR-IOV VFs\n");
> +			break;
> +		}
> +
> +		if (num_vfs > total_vfs) {
> +			dev_warn(adev->dev,
> +				 "sriov_numvfs=%ld exceeds TotalVFs=%d, using 1 VF\n",
> +				 num_vfs, total_vfs);
> +			adev->num_vfs = 1;
> +			break;
> +		}
> +
> +		adev->num_vfs = num_vfs;
> +		break;
> +	}
> +
> +	kfree(params);
> +}
> +
>   /**
>    * amdgpu_virt_request_full_gpu() - request full gpu access
>    * @adev:	amdgpu device.
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
> index 7b0066758119..f9575c5e8476 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
> @@ -378,6 +378,9 @@ struct amdgpu_video_codec_info;
>   #define amdgpu_sriov_vf(adev) \
>   ((adev)->virt.caps & AMDGPU_SRIOV_CAPS_IS_VF)
>   
> +#define amdgpu_sriov_pf(adev) \
> +((adev)->num_vfs > 0)
> +
>   #define amdgpu_sriov_bios(adev) \
>   ((adev)->virt.caps & AMDGPU_SRIOV_CAPS_SRIOV_VBIOS)
>   
> @@ -476,6 +479,8 @@ static inline bool is_virtual_machine(void)
>   
>   bool amdgpu_virt_mmio_blocked(struct amdgpu_device *adev);
>   void amdgpu_virt_init_setting(struct amdgpu_device *adev);
> +void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev);
> +bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev);
>   int amdgpu_virt_request_full_gpu(struct amdgpu_device *adev, bool init);
>   int amdgpu_virt_release_full_gpu(struct amdgpu_device *adev, bool init);
>   void amdgpu_virt_deactivate(struct amdgpu_device *adev);

