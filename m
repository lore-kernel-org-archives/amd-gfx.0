Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDCC606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KX+YIX0s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FCA110ED55;
	Tue,  1 Dec 2026 06:16:08 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011028.outbound.protection.outlook.com [40.107.208.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B02C10ED55
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:16:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K5Uh8e7N4ay1vGuLFeI473u8blivCCxHOXMIrvBQPm6JOISLxtuFhiHEgP8fjn7JHSoe5MP53W0bTRrzr7H4+C2BKBc+zAlBMCgoaS0hEB9hKiA45pF+qw25ilez8tGKY0KLu2Q0GH0zA26B7jphO4UKfcp5UyLLAN3TPO8LHm5QuyGvgm7HbvBe+TfjpdVkygP+GpjfKJGLCHwTg4OaUI1XW8hgp2o8VM3oMBwV4a2I5XYcSeWZ9/Cs5vF9UNNk+9pY3hMrluZemBIEXyGHY9WXAsol3o0nE+2AKPahK8nGy1J5IF2VhVEmqcSdSAG0Io1k9mvBmsdCbXHZwXzjDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lY+Ew453SSIdLK+SWCfqr9DYMRAmmmb77AtV/P2pb5g=;
 b=JGur+U2/ctN9CcdWjCnZ9V0lr9O/I7/caxr5NEDMCEDsSIUszERb+FlAewnBhUrhF7IPTt5gccvXju3ApOiiCZ/OMdsRov5V2fEhUM4eGu5t/Li+iTVQKeSQI4J5ssdj4e38DDPLRAXRkukMXZYlZ/hVb6uN0zmQ1r0hAyewHboNdfbZJIarn+MBLPwv51KMFchs/JZAeJDWLh7bRv3kHss5+Ko5pbAVFVfqNJqXJvD5s2hywF0MSSelIRmsx6gpA8krPNNFLxQVx1SWjumqT4O57wX7xa8kZ34zz/8jDH1go8EKrxx19mAIhWKHrmYNyxG3+5Ed0y79uWK55SgPnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lY+Ew453SSIdLK+SWCfqr9DYMRAmmmb77AtV/P2pb5g=;
 b=KX+YIX0sAS6gdYOGNoi8QfBCHqEKw6yIAtt8xJW6wpFSZXAGpZ8wX58QsYUkB4GvIh2uBrHZnrf/qObDGEjFw12JAZ2Ok4YmpfP7lEXRRyW10vco5uNE+fNMF1e4r6T5qua7GREi/yEJHjrbZkuOWaNK4MPFAcTLekOfaqoFgoA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN6PR12MB8471.namprd12.prod.outlook.com (2603:10b6:208:473::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 06:15:59 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:15:59 +0000
Message-ID: <26aa7bda-ec2a-4dff-b391-8a544609a19b@amd.com>
Date: Tue, 1 Dec 2026 14:15:52 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/9] drm/amdgpu: allocate and fill dummy PDs/PTs
To: christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, natalie.vock@gmx.de,
 Alexander.Deucher@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 timur.kristof@gmail.com, cascardo@igalia.com, tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
 <20260928151041.1857-3-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-3-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TYCP286CA0077.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b3::9) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN6PR12MB8471:EE_
X-MS-Office365-Filtering-Correlation-Id: c6994456-815c-494a-6d57-08df4f72910a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261022105027099003|261022075727099003|261102123227099003|56012099006|11063799006|10067099003|261026140227099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261021123027099003|261028144727099003|261021121427099003|261009221227099003|18002099003|261009223027099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: ghzVYx2Muc8riN72XJMyQM7z+xTSTpjWqZPUU8dT7JOVOdfu1cp6/Ve+lIBLf0LfRoUdioIMOzHrjwMk5XbgIq/eldWSuI7okaD/xQDvENzpsm+9UhMMwzDQCcNg9c1YStpBdoNPUwKNNvR5T7bd2qnm6pBZ/oOrhHd9e5QtP7EAhROjtDLslDbl37VBa2nDycujjpxnQ3FPvHuYK2IvJ6KB5cheaH2uFjG6cp+DAt/sTD4HHWq5FH/6ZcqLqXRL+dU4mR5JfcP1v2xiqiUdHT6/AV+UnD5Qr1D9s/R8Trj/RhWAUnkyU4u8+cxRLHfcN+HcmQU9TorUT4UM44M0QoiYPT3OMmKK9ErqKWjIw1JQhGCvdQxFP+XkQ6YsUNlf+t0bEGADcfCwQAq+3begUxHAJ/cydA8pTupiodN+PyWO694CXjIQMHcM2Fkoc02cf3ushIXAOBqQMGxEEQnZJvgvOjcAOY6Y9KR9v/Sjf8Vl1JOG5GPIhiKqNl2IqMjYo215i7sS2jpXrgK0xxwgaTM7srmJBtY3nEUSUXH86eUkUj7gTNRIEhrQm89y35J3g5t/CzLa3gXffTuZbu2cETqNPA/WpSwNYgKeFqUYtThoOckuBW5rTMVgyivcbBqbWLeq7uif42QYGI4H6jdzGHA8kQGThNwRG1jhmmU69Dc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261022105027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006)(10067099003)(261026140227099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261021123027099003)(261028144727099003)(261021121427099003)(261009221227099003)(18002099003)(261009223027099003)(22082099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R1F3ZzVNRW1Pc3llZ0FTWW43dFB6RXRaNEVtQ0hReGNOTThDcVNjUnVHdjUx?=
 =?utf-8?B?djJWNXRUdWdvWVoyc1ZrV0FtVkFWeEhDZDlxMU1LV2JtdWlTRjRDNVVwOG9Q?=
 =?utf-8?B?Q2RHcGxJNjNIUVcvM1oweWFlZ1lEdnRwSnNlZHNtbGZZbWNYVW1PN2NWbnBp?=
 =?utf-8?B?THlaQnZuQVZmOW9nUnYzN08zem5KazU2RmpmbWhhMWNEMnRRWCtsaUFOaFpY?=
 =?utf-8?B?NktrMlVDcEhHRnlKQVlMVGhlUVdiS2g4MHZiZXpXQUd4NlB0cnVCekVxbk5v?=
 =?utf-8?B?WTYzOEt6bWJWWTVMM0xTKzFWQkh0dGp3U25iaUd4UDVaL2tkWDk1cGVuWUhx?=
 =?utf-8?B?QVNFWlJUTG9vb1oya0toYmtBUkl0aTdxSEdmOUR6M0F2eGxWSEdwQnBBZHI3?=
 =?utf-8?B?UkNaeFlIN1ladXFJT3RyT1RpVUlORXpzRkpSTGhGZWJ1eVdpOVdLZE81dDNa?=
 =?utf-8?B?VG1RN3NubE5ObWd4RVhDbWVBTWt1NDVYRHp4aC9BQllPNHpzUXpjQTVXQjNz?=
 =?utf-8?B?NHVHNG4xdkdKdVd3aEVNTncyNFRrSVp4UVVuVk5waGtWZGFjQTlzYnZnYXN5?=
 =?utf-8?B?SEVGZmtOeHI1MnZnRWNrYktLT2JjYjFadlJiWlpXYlVMNVJzeWRrY1llUDI5?=
 =?utf-8?B?cE5SVm5vZnVrdDYxbWpoNEo5ZFZvYkpieUJPajNtOC9OQmtsWld5YjNZRUx2?=
 =?utf-8?B?bU9hMUlKZEtHNVQxZjFXaE95aGZZS0h2WEMwNjVEcVBhSkJGLzNUeW9TRkVJ?=
 =?utf-8?B?ZFM3SUxjS2J3VWtJT252L1dONC90MDByRkhHMFVKcnp2MGtnd0o4eVpZdWRS?=
 =?utf-8?B?dmJuNXY4L2tjTUdIOEpZUjFSeUh3RzhWN25VMzdzbkE2ZmpsNDUwQndtWUxw?=
 =?utf-8?B?bUhOaEFxbER0V0dla0pqcXAxV1RneXdHUXFvcklpZExxREIwbkxIWEp1Z2x0?=
 =?utf-8?B?NkpVZFA2ZkdSUXdLYUpHbTBCdnFRaXhkM01NUEYzYm55d0V4M1VIbzNvVVVz?=
 =?utf-8?B?c2cxdGVTUVV4NEJGSkpnU1pFd2ZYL0lSWlV6MFZMMC9lQzhIN253OXpuUm5h?=
 =?utf-8?B?c0JZcE90bU5sMUNpcWdSalBZNlVpa201Vm5MRjFzRTlEWloxRi9rYlJmWHY2?=
 =?utf-8?B?U0l3Tk1XTUExMEZNcENOZC9FcDRMWVJ0Kyt0c3Z6S21seWN0OStXTEdnRm1n?=
 =?utf-8?B?RTlKL0JIOGthQzZVREgzQUZhZ3VSd1NreFk0RDlTL25vMUdRREJqRzlWakQ1?=
 =?utf-8?B?VkFCekd5MU5HN1pzNTFxaXcwbUhZbTVWWmEzM0UrUDI4NUV5MEIvTVNHQk5m?=
 =?utf-8?B?RWowTEFLRnpkMFJWcU9pTnNuWkE0TE5lZXdVYU96dG1VbkRITnRHT1pHOUE2?=
 =?utf-8?B?SVliTnJ2Q0MzcTVWRytWSjlLV09BaGcvaDlWcG4rTFJCRHYrU0VsNE5rWlAz?=
 =?utf-8?B?M0YvRCtEeFArTnJVRnYwNXlFSmd0a09HZ2ptL0JyNGZNMFVHSlBqT2FLUHNz?=
 =?utf-8?B?aTRJdXpvamNqWVBGbmFJNlk1U2lObWcxWUluaXA0S1ovSlZRekJiQjRaWnl5?=
 =?utf-8?B?ekFXTXhSS2ZzZnh5dzcvZ2xWTzROTUNBU01yc2pWSXdvT2kvbG45bVU0ZzQx?=
 =?utf-8?B?K3lQOXhzOEUyRWowSmJFT0tNeW5FekplQjFHTWpOWkZCSnJzdTNsOTFlejNx?=
 =?utf-8?B?UDhvdmhaS3hXanQwS0d5WDFpNG9zZkthQUFzb0N4ZHhhQWtBNzJ5aDJoYWRn?=
 =?utf-8?B?WHVzaDhUU2E1Y3Npc0t6YjcvRW9uNlI4SW03RGRMRHFQekpaQjZWeUV4SzIy?=
 =?utf-8?B?U0hDSWdwNDFkb2FmY1NQRUpHcFpneGQ3NTIrdXhFL2dCQWh5UVl5YUdhbi9I?=
 =?utf-8?B?RGlicytiZDNkeTJEK2IzZzVDUjVkYmZNVUJFSjA1UnI4WVZmU3k1OHM3U3lj?=
 =?utf-8?B?b0krT3RzZis3N3RvU1FBQ3BpbjNMRktnOHBsZi9MOXFGd3VxeWhuOTVOeVRs?=
 =?utf-8?B?SHhFZUZpVHRJRXlWc2FZL3lETjJoNVVyZWxFQjVNTnVneFlBZnk0LzdZTzZi?=
 =?utf-8?B?OXU5UWVuTmxHNG5uMC92YnNkTGV2dFlSTkpXd1p4Mi9GcVRTcFgxbENWWGR3?=
 =?utf-8?B?b0FpUzB3VExKd21oMVhxTVArU0FTUXhMRGtTeWF3Mk8vOUlBdmdlNDR1b0tI?=
 =?utf-8?B?d0JBTktCN3RaUWYrdmM1bEphTzBpM0tZc2llOEV0UnZ1SDA1ZDVvNE5heFNY?=
 =?utf-8?B?ZllXV0hHZnFubW9QWmFFK2tVTHllOVhjWVlhK3g2eW9mQWNjNlBUelNsWUs4?=
 =?utf-8?B?cGxlNTFDL1RTOEZsNTRkUlBBcXV0b2RvRUFVZ1BMUU9SbEhHMlR3Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6994456-815c-494a-6d57-08df4f72910a
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:15:59.0509 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: raFL3vJB9tHwOPJdTdGmA01jdZS8exDX3loSXgjVCWhIGo/9AQYpKFLssIB4BgpUtXCOkEKBRyoh3lAIAf5mFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8471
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 9/28/2026 11:10 PM, Christian König wrote:
> Allocate some PDs/PTs which just point to the dummy page.
> 
> Those can be used in page faults to redirect recoverable page faults
> to the dummy page.
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        | 11 +++-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        |  7 ++-
>   .../gpu/drm/amd/amdgpu/amdgpu_vm_internal.h   |  2 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c     | 57 +++++++++++++++++++
>   4 files changed, 74 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 7b9494375649f..f02a99b753c22 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -2908,8 +2908,10 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
>    *
>    * Initialize the VM manager structures
>    */
> -void amdgpu_vm_manager_init(struct amdgpu_device *adev)
> +int amdgpu_vm_manager_init(struct amdgpu_device *adev)
>   {
> +	int r;
> +
>   	/* Concurrent flushes are only possible starting with Vega10 and
>   	 * are broken on Navi10 and Navi14.
>   	 */
> @@ -2921,6 +2923,10 @@ void amdgpu_vm_manager_init(struct amdgpu_device *adev)
>   	spin_lock_init(&adev->vm_manager.prt_lock);
>   	atomic_set(&adev->vm_manager.num_prt_users, 0);
>   
> +	r = amdgpu_vm_pt_alloc_dummies(adev);
> +	if (r)
> +		return r;
> +
>   	/* If not overridden by the user, by default, only in large BAR systems
>   	 * Compute VM tables will be updated by CPU
>   	 */
> @@ -2940,6 +2946,8 @@ void amdgpu_vm_manager_init(struct amdgpu_device *adev)
>   #else
>   	adev->vm_manager.vm_update_mode = 0;
>   #endif
> +
> +	return 0;
>   }
>   
>   /**
> @@ -2951,6 +2959,7 @@ void amdgpu_vm_manager_init(struct amdgpu_device *adev)
>    */
>   void amdgpu_vm_manager_fini(struct amdgpu_device *adev)
>   {
> +	amdgpu_vm_pt_free_dummies(adev);
>   	amdgpu_vmid_mgr_fini(adev);
>   	amdgpu_pasid_mgr_cleanup();
>   }
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> index 98cdd7e3475fb..c59647554b416 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> @@ -411,8 +411,11 @@ struct amdgpu_vm_manager {
>   	int					vm_update_mode;
>   
>   	/* Global registration of recent page fault information */
> -	struct amdgpu_vm_fault_info	fault_info;
> +	struct amdgpu_vm_fault_info		fault_info;
>   	unsigned int				npa_vmid;
> +
> +	struct amdgpu_bo			*dummy_pd[AMDGPU_VM_PTB + 1];
> +	uint64_t				dummy_dst[AMDGPU_VM_PTB + 1];
>   };
>   
>   struct amdgpu_bo_va_mapping;
> @@ -424,7 +427,7 @@ struct amdgpu_bo_va_mapping;
>   extern const struct amdgpu_vm_update_funcs amdgpu_vm_cpu_funcs;
>   extern const struct amdgpu_vm_update_funcs amdgpu_vm_sdma_funcs;
>   
> -void amdgpu_vm_manager_init(struct amdgpu_device *adev);
> +int amdgpu_vm_manager_init(struct amdgpu_device *adev);
>   void amdgpu_vm_manager_fini(struct amdgpu_device *adev);
>   
>   long amdgpu_vm_wait_idle(struct amdgpu_vm *vm, long timeout);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index 8ebb0b033291e..3c48a3401e2a4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -130,6 +130,8 @@ void amdgpu_vm_pt_free_work(struct work_struct *work);
>   void amdgpu_vm_pt_free_list(struct amdgpu_device *adev,
>   			    struct amdgpu_vm_update_params *params);
>   int amdgpu_vm_pt_map_tables(struct amdgpu_device *adev, struct amdgpu_vm *vm);
> +int amdgpu_vm_pt_alloc_dummies(struct amdgpu_device *adev);
> +void amdgpu_vm_pt_free_dummies(struct amdgpu_device *adev);
>   
>   /**
>    * amdgpu_vm_begin_critical - start the critical section of the update
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index e8f441e018839..285f17c7705b4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -990,3 +990,60 @@ int amdgpu_vm_pt_map_tables(struct amdgpu_device *adev, struct amdgpu_vm *vm)
>   
>   	return 0;
>   }
> +
> +/* amdgpu_vm_pt_alloc_dummies - allocate dummy PDs/PTs
> + *
> + * @adev: the amdgpu device pointer
> + *
> + * Allocate some dummy PDs/PTs which can be used to redirect page faults to the
> + * dummy page.
> + */
> +int amdgpu_vm_pt_alloc_dummies(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_vm_manager *vm_mgr = &adev->vm_manager;
> +	int r;
> +
> +	for (int level = AMDGPU_VM_PTB; level != vm_mgr->root_level; level--) {
> +		size_t size =  amdgpu_vm_pt_size(adev, level);
> +		uint64_t addr, flags;
> +		void *ptr;
> +
> +		r = amdgpu_bo_create_kernel(adev, size, 0,
> +					    AMDGPU_GEM_DOMAIN_VRAM,
> +					    &vm_mgr->dummy_pd[level],
> +					    &vm_mgr->dummy_dst[level],
> +					    &ptr);
> +		if (r)
> +			return r;
> +
> +		if (level == AMDGPU_VM_PTB) {
> +			addr = adev->dummy_page_addr;
> +			/*
> +			 * TODO: We want to have separate dummies for reads and
> +			 * writes.
> +			 */
> +			flags = AMDGPU_PTE_VALID | AMDGPU_PTE_SNOOPED |
> +				AMDGPU_PTE_SYSTEM | AMDGPU_PTE_EXECUTABLE |
> +				AMDGPU_PTE_READABLE | AMDGPU_PTE_WRITEABLE;
> +		} else {
> +			amdgpu_gmc_get_pde_for_bo(vm_mgr->dummy_pd[level + 1],
> +						  level, &addr, &flags);
> +		}
> +
> +		for (int i = 0; i < amdgpu_vm_pt_num_entries(adev, level); i++)
> +			amdgpu_gmc_set_pte_pde(adev, ptr, i, addr, flags);
> +	}
> +
> +	return 0;
> +}
> +
> +void amdgpu_vm_pt_free_dummies(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_vm_manager *vm_mgr = &adev->vm_manager;
> +	void *ptr;
> +
> +	for (int level = AMDGPU_VM_PTB; level != vm_mgr->root_level; level--)
> +		amdgpu_bo_free_kernel(&vm_mgr->dummy_pd[level],
> +				      &vm_mgr->dummy_dst[level],
> +				      &ptr);
> +}

Tested-by: Honglei Huang <honghuan@amd.com>


