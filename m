Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83634606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bhy4CIXE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 212B610E325;
	Tue, 22 Dec 2026 09:04:33 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012020.outbound.protection.outlook.com [52.101.53.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F004410E325
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:04:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u84DwFsN5oTmAvizDEvX1foSvysL7OfAWK+xz2eGHpXM1AA3mWwtStCuaPafc8kWstBCsHH1BxlAkvWUXmDquOX3HJyHEEA1F1cprciqXDvdoQyOKwvC0ySNwaQJhOYoOE460ywwEM9yn55F7a2slGIio+nctFSAma3sh4mXZ3R49aLkZtvogG5kRWIWOKkB11d8xNmJwnnCjflW4TaFLXAE8ZPrm218KLWfW6kl0Hc3XO72A74i3PrFmfq8kPhS20Zvysp29BCQGSqEgdZVUsUCw8s+swxInC/zRd6w5C74PMplcqI57z1cIiUgNhj96pftlP4Q0MVUmhZW15EXcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HYDtXUWzXDCCIoQe9HR+Jgu3Ug89IvlqMvz/x1MUBTA=;
 b=f5el5GMoBnXfY53yHJlwdpm9UlcCmh2GoCBgwxKTtugh8ooX76OgK/BaTUd+DtVboWR99CICKeDYNclD9njIGPzp6OZ1DsS1lDlxRQlFbEbu9DOVf6PppoCooP1aY/RNNyTKbLMRnYLcS/c0tCFtXHXVbefSLBP1PLyEiMqL9Cl17LJESsiqsOHJa9FfwFljAcbBZKQEhtrVMV3hkAbP7eGcjglGHT62JWgMp0XYYKhAJXfE7+tmcNTZl9qA48hZSnPab4qzobzUyT9xOISHhnSeOSu06sPis9yWi0ptQtlEnp01cQW+rE3tk8Otf8XNvxvLAlUvsxA1nQuGHsPlQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HYDtXUWzXDCCIoQe9HR+Jgu3Ug89IvlqMvz/x1MUBTA=;
 b=bhy4CIXEXN7vZ+RAghuY5PUDHzYqNi5/swu8x1LrfHt2kqtg8rQDU+FXbDXRF18RClt7U93AMJgE3xrT0kukUTTAPL18fiyiyTKx3e/dcMUK6p9n3n2cU5B96A01IMPoUYsumwduqj0U8KMy87grmdIDllIvOvTd+pcP5ku8xPY=
Received: from BN9PR03CA0595.namprd03.prod.outlook.com (2603:10b6:408:10d::30)
 by LV8PR12MB9690.namprd12.prod.outlook.com (2603:10b6:408:296::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:04:22 +0000
Received: from BN7PEPF0000009C.namprd04.prod.outlook.com
 (2603:10b6:408:10d:cafe::5c) by BN9PR03CA0595.outlook.office365.com
 (2603:10b6:408:10d::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 09:04:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN7PEPF0000009C.mail.protection.outlook.com (10.167.248.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 09:04:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:04:21 -0600
Received: from [10.66.17.48] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:04:20 -0600
Message-ID: <f3f936c1-27b2-4892-b35c-215d5e818558@amd.com>
Date: Tue, 22 Dec 2026 17:04:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 12/34] drm/amd/sriov: update PF PSP init for IOVM
 firmware
To: Emily Deng <Emily.Deng@amd.com>, <amd-gfx@lists.freedesktop.org>,
 <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
 <03c895349c3ea2ce12e726c4a978463fdcf42174.1796380206.git.Emily.Deng@amd.com>
Content-Language: en-US
From: "Chang, HaiJun" <haijun.chang@amd.com>
In-Reply-To: <03c895349c3ea2ce12e726c4a978463fdcf42174.1796380206.git.Emily.Deng@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009C:EE_|LV8PR12MB9690:EE_
X-MS-Office365-Filtering-Correlation-Id: dbfa95cc-a889-4c81-da3d-08df600a91a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: L2TXFWi9+1RFo0T/jdEOampiaAU2p2ar50QegfxCEqis2e1BQaWaHzmu8VIg+PZdwusQPvz4D4Y21/7SMSeVb7yEXy/qFNMQo08arOJaZTdHLfLummKiEIR9SnEHZAT2rupUP1ABONH1NePKGVNv/EAFuOgT8QxvbG9aixunQhZ4ahaolB6ylTd6GiFVjuIdgl+257rVY4mLWSciIEN39kzS5LVn8xjvKu86z7Au/wy7L//xAquTlVzMc0F/JpODvfDg+RqjcxmZMs9o28921nGvbHaUTBh4hHtd9a+ABaOIDKX6eHVqItCn+WDb2vPqD2lJ6zLmdSG79Pl5QG8U05EwiTCJbpQHLtg4/HJHwW+tFIr4hVdprijeY53sSKBwaEOM98W4/hkQkfWVnJSh0dmuHpjlNDpo78g779bJMCwTcoaRlYHIYd98TvX+AmGOODNjIsg/LA5rWMn7IvdN93f9FMw4gAZv2kwTwm4y+geQs3v5vNZtaWEPA2ZIxUJj33SXocFWxdea5fP2MHgGluGKWiZYJxpzPNlpGgOSmcCOQnruNx4M9/uIrmUbH/onGRAOF4JqtLdJ5SM/Gz4yEaIQfOUelDSUsDHOtvJqiJkrECstNOTkbQGjy/p5Qh037oi1H1iN+pvO0VrAI3cI7gSO74Jcuj1M9J6W0cUGHeep/6iWc8EhZo2otNUIgy6d55qzmfrq3yYqiwf2nBSI8A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ygmTp36lAzFoH+twkW69whr94OoSC4obmGxidHWMo3DuT9zjf8ZNqkFOM1E7cM31O1qyL1UzJOND+GRqQ/FI4fiJ8HLa6YuEy2zSyrRwD0dtKEQkksLdDmOp1jn/B9VOs2tRxoDnmd8fiiWGKdaas83wCfgzjA2NvETsj560E6k/04lQRXy0ck14dx0MVopnJ26Kh+Vrr5rHyCgjRshLxufnJfaLrQeJ669kmTuTHrrlKugF4Cbg5OZk9L6usILmkzaI0ito5vLMFwlcXMTP2YE6iRiXKE/jaaB4v6jo5q1SuBJmAtAD1TYqBl6eiQTwl9k5+JB6ifYbTmPGtTXPCTlF10s8/zisQdScBgygmgCE4+UcRU9R93vcO7ZA+uCNbubqUpmRGeZZBegcO3XSeMgND2n4f/CewKlY6bbF4OkTbVZ7m0NvxNmdM2cgwkL0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:04:21.8654 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dbfa95cc-a889-4c81-da3d-08df600a91a0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF0000009C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9690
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:54 PM, Emily Deng wrote:
> Stage SR-IOV PSP firmware in PF-visible VRAM, load the IOVM driver
> during PSP hardware start, and configure the enabled VF count.
> 
> Signed-off-by: Emily Deng <Emily.Deng@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c | 87 ++++++++++++++++++++++---
>   1 file changed, 77 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> index 28c6f3a20e78..93f6452d6154 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> @@ -711,8 +711,12 @@ static int psp_sw_init(struct amdgpu_ip_block *ip_block)
>   		}
>   	}
>   
> +	/* SR-IOV PSP firmware staging must be in PF-visible VRAM. */
>   	ret = amdgpu_bo_create_kernel(adev, PSP_1_MEG, PSP_1_MEG,
> -				      (amdgpu_sriov_vf(adev) || adev->debug_use_vram_fw_buf || adev->gmc.xgmi.connected_to_cpu) ?
> +				      (amdgpu_sriov_vf(adev) ||
> +				       amdgpu_sriov_pf(adev) ||
> +				       adev->gmc.xgmi.connected_to_cpu ||
> +				       adev->debug_use_vram_fw_buf) ?
>   				      AMDGPU_GEM_DOMAIN_VRAM : AMDGPU_GEM_DOMAIN_GTT,
>   				      &psp->fw_pri_bo,
>   				      &psp->fw_pri_mc_addr,
> @@ -766,6 +770,9 @@ static int psp_sw_fini(struct amdgpu_ip_block *ip_block)
>   	amdgpu_ucode_release(&psp->ta_fw);
>   	amdgpu_ucode_release(&psp->cap_fw);
>   	amdgpu_ucode_release(&psp->toc_fw);
> +	amdgpu_ucode_release(&psp->iovm_drv_fw);
> +	memset(&psp->iovm_drv, 0, sizeof(psp->iovm_drv));
> +	psp->iovm_enabled = false;
>   
>   	kfree(psp->cmd);
>   	psp->cmd = NULL;
> @@ -2181,6 +2188,28 @@ static int psp_asd_initialize(struct psp_context *psp)
>   	return ret;
>   }
>   
> +static int psp_set_num_vfs(struct psp_context *psp, uint32_t num_vfs)
> +{
> +	struct psp_gfx_cmd_resp *cmd;
> +	int ret;
> +
> +	cmd = acquire_psp_cmd_buf(psp);
> +	cmd->cmd_id = GFX_CMD_ID_NUM_ENABLED_VFS;
> +	cmd->cmd.cmd_num_vfs.number_of_vfs = num_vfs;
> +
> +	ret = psp_cmd_submit_buf(psp, NULL, cmd, psp->fence_buf_mc_addr);
> +	if (!ret && cmd->resp.status) {
> +		dev_err(psp->adev->dev,
> +			"PSP failed to set SR-IOV num_vfs=%u, status=0x%x\n",
> +			num_vfs, cmd->resp.status);
> +		ret = -EIO;
> +	}
> +
> +	release_psp_cmd_buf(psp);
> +
> +	return ret;
> +}
> +
>   static void psp_prep_ta_unload_cmd_buf(struct psp_gfx_cmd_resp *cmd,
>   				       uint32_t session_id)
>   {
> @@ -3538,15 +3567,6 @@ static int psp_hw_start(struct psp_context *psp)
>   			}
>   		}
>   
> -		if ((is_psp_fw_valid(psp->intf_drv)) &&
> -		    (psp->funcs->bootloader_load_intf_drv != NULL)) {
> -			ret = psp_bootloader_load_intf_drv(psp);
> -			if (ret) {
> -				dev_err(adev->dev, "PSP load intf drv failed!\n");
> -				return ret;
> -			}
> -		}
> -
>   		if ((is_psp_fw_valid(psp->dbg_drv)) &&
>   		    (psp->funcs->bootloader_load_dbg_drv != NULL)) {
>   			ret = psp_bootloader_load_dbg_drv(psp);
> @@ -3583,6 +3603,26 @@ static int psp_hw_start(struct psp_context *psp)
>   			}
>   		}
>   
> +		if (amdgpu_sriov_pf(adev) &&
> +		    is_psp_fw_valid(psp->iovm_drv) &&
> +		    (psp->funcs->bootloader_load_iovm_drv != NULL)) {
> +			ret = psp_bootloader_load_iovm_drv(psp);
> +			if (ret) {
> +				dev_err(adev->dev, "PSP load iovm_drv failed!\n");
> +				return ret;
> +			}
> +			psp->iovm_enabled = true;
> +		}
> +
> +		if ((is_psp_fw_valid(psp->intf_drv)) &&
> +		    (psp->funcs->bootloader_load_intf_drv != NULL)) {
> +			ret = psp_bootloader_load_intf_drv(psp);
> +			if (ret) {
> +				dev_err(adev->dev, "PSP load intf drv failed!\n");
> +				return ret;
> +			}
> +		}
> +
>   		if ((is_psp_fw_valid(psp->sos)) &&
>   		    (psp->funcs->bootloader_load_sos != NULL)) {
>   			ret = psp_bootloader_load_sos(psp);
> @@ -3600,6 +3640,14 @@ static int psp_hw_start(struct psp_context *psp)
>   		return ret;
>   	}
>   
> +	if (amdgpu_sriov_pf(adev)) {
> +		ret = psp_set_num_vfs(psp, adev->num_vfs);
> +		if (ret) {
> +			dev_err(adev->dev, "PSP set SR-IOV num_vfs failed!\n");
> +			return ret;
> +		}
> +	}
> +
>   	if (!amdgpu_in_reset(adev) && !adev->in_suspend) {
>   		ret = psp_update_fw_reservation(psp);
>   		if (ret) {
> @@ -3942,6 +3990,14 @@ static int psp_prep_load_ip_fw_cmd_buf(struct psp_context *psp,
>   	int ret;
>   	uint64_t fw_mem_mc_addr = ucode->mc_addr;
>   
> +	if (amdgpu_sriov_pf(psp->adev)) {
> +		ret = psp_copy_fw(psp, ucode->kaddr, ucode->ucode_size);
> +		if (ret)
> +			return ret;
> +
> +		fw_mem_mc_addr = psp->fw_pri_mc_addr;
> +	}
> +
>   	cmd->cmd_id = GFX_CMD_ID_LOAD_IP_FW;
>   	cmd->cmd.cmd_load_ip_fw.fw_phy_addr_lo = lower_32_bits(fw_mem_mc_addr);
>   	cmd->cmd.cmd_load_ip_fw.fw_phy_addr_hi = upper_32_bits(fw_mem_mc_addr);
> @@ -4708,6 +4764,12 @@ static int parse_psp_v2_bin_descriptor(struct psp_context *psp,
>   		psp->spdm_drv.size_bytes	= le32_to_cpu(desc->size_bytes);
>   		psp->spdm_drv.start_addr	= ucode_start_addr;
>   		break;
> +	case PSP_FW_TYPE_PSP_IOVM_DRV:
> +		psp->iovm_drv.fw_version	= le32_to_cpu(desc->fw_version);
> +		psp->iovm_drv.feature_version	= le32_to_cpu(desc->fw_version);
> +		psp->iovm_drv.size_bytes	= le32_to_cpu(desc->size_bytes);
> +		psp->iovm_drv.start_addr	= ucode_start_addr;
> +		break;
>   	default:
>   		dev_warn(psp->adev->dev, "Unsupported PSP FW type: %d\n", desc->fw_type);
>   		break;
> @@ -4778,6 +4840,9 @@ int psp_init_sos_microcode(struct psp_context *psp, const char *chip_name)
>   	if (amdgpu_is_kicker_fw(adev))
>   		err = amdgpu_ucode_request(adev, &adev->psp.sos_fw, AMDGPU_UCODE_REQUIRED,
>   					   "amdgpu/%s_sos_kicker.bin", chip_name);
> +	else if (amdgpu_sriov_pf(adev))
> +		err = amdgpu_ucode_request(adev, &adev->psp.sos_fw, AMDGPU_UCODE_REQUIRED,
> +					   "amdgpu/%s_sos_sriov.bin", chip_name);
I'd prefer to avoid maintaining two sos.bin files for SR-IOV and 
non-SR-IOV configurations. Instead, we should either provide IOVM as a 
separate iovm.bin or integrate it into common sos.bin.
>   	else
>   		err = amdgpu_ucode_request(adev, &adev->psp.sos_fw, AMDGPU_UCODE_REQUIRED,
>   					   "amdgpu/%s_sos.bin", chip_name);
> @@ -4867,6 +4932,8 @@ int psp_init_sos_microcode(struct psp_context *psp, const char *chip_name)
>   
>   	return 0;
>   out:
> +	amdgpu_ucode_release(&adev->psp.iovm_drv_fw);
> +	memset(&adev->psp.iovm_drv, 0, sizeof(adev->psp.iovm_drv));
>   	amdgpu_ucode_release(&adev->psp.sos_fw);
>   
>   	return err;

