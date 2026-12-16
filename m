Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34745606A33A
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KKgIOw0t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B88DF10E610;
	Wed, 16 Dec 2026 09:13:45 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011006.outbound.protection.outlook.com
 [40.93.194.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE08310E610;
 Wed, 16 Dec 2026 09:13:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uwa9k6nySHz1bIrRA4bZ7tswxyXWsSPanXjS5RF2k7QRImj5PoKrjgML5ivS6Xpmv8ifqIcUaDPjfs7warUI117ZnhM1JFSdI0QiQbj3fmDDjgCbs54wQRo3I9EajFMljrEckLLOiltRAueq5c4DTKw0FY6WL1a3fmJ5ZxeWmrLXppv0p+wyz17xTTxKUC2ZX0Lh7JedA6FXiHHBnbDRKVKbnIZ+MMhN6uixsLWca3nnaC6b2ShWx8MdyEnQkb10xs+OzBUxoc50hgzHGY75Kk508HZc+MQWmcZMQf4XRi3aA5ftJk3GNgX5snAsod6kRIPbC4md6wAhrWu4JP/urA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7WmKXt/66t3mlQVIsV298p1ew6C6KWHDA0xqsUyVsMw=;
 b=VMMkN9bRbjJurWui/5xvG4DlAZ/p9MtlaLhBMB7t4wE8x1zVyxVc827nlk2ico6uO0WIgVaVRMSRBdaZoKawuLzPF48nR7CvmIEw6mJL06Oj6TqFKVkZYIRyh3RwhpqwTdsZv6/IinJEXecLfvLY255t9oHs4tyo6RiOxny0Phr6uz4xVEWle/J07rEa8ZI35yzPT8YMN4FL/PiPaa8XfgMqYyuGk0t65+hPccZrgYFfS9P/+dgyGcw7CBhz+C2b5/HOPy4QXfBv9IcDKInOZLrRezPUklJcAQW+fVF/pNwrf/Xhrgu+L5UBhY9ZLvO+XguVT3So7aN0SXdgYu81tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7WmKXt/66t3mlQVIsV298p1ew6C6KWHDA0xqsUyVsMw=;
 b=KKgIOw0tVF4u64OpiaPUiWIn0hDaM0gpbFBp8PDXwgx7YwVnKQu3tUhjjldOYaCF0IN8IITUyl8CPNiCW8D5YjeZWAPWRn7FSTb+PrF9ngIAV0ujkfVbB3K10+I25Rf14Qhn6gQ7uAqlswwv0Ku75e1HChexZ6a+EFQD3clnpNY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DM6PR12MB4330.namprd12.prod.outlook.com (2603:10b6:5:21d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:13:37 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 09:13:37 +0000
Message-ID: <8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com>
Date: Wed, 16 Dec 2026 10:13:31 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>,
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
 <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
 <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
 <CAEdQ38FwrHdLCi27JVqgi=owg0uu6Ldg2bY613xyaCTRf_sHjA@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <CAEdQ38FwrHdLCi27JVqgi=owg0uu6Ldg2bY613xyaCTRf_sHjA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1PR13CA0264.namprd13.prod.outlook.com
 (2603:10b6:208:2ba::29) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DM6PR12MB4330:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f606ec6-6c4e-4e45-4a75-08df5b54ddc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|11063799006|4143699003|56012099006|6133799003|22082099003|18002099003|261022075727099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8Fh6zQ13G8KFeMli1bys15rYln8zZ08J0ZjDtEtavuch8wiRg/6Ce49m8bndHu3YukWkDGt+Nqaa2t5f06IJPsW2XTYuGlv0ncDyzU3wIRonQxjoVDOiSjY53uwxQw5pTxlHWGKNu5eP8nztg5iRPzDC5Vrny04BXbJveX8qg/ky5KXbdqxj25QAicgWj+AsbIM9vlhh2HKZwJOm2L6KWemllevjxxyhF+ZEjlPkMC2uZGYAsrXFbxGvwVWYrqdhJZPpXelsogV6Nb17QgUAhw9xGsqR24P2Uulmus/h7cAhxgP8noV0o5/F01lZM5Xpp7mEYdnGR25VYu/xsEP/NWTPAdSFnmpojT9lEKejw+BXLVbefB/a8FQrTDw69hlgeJz7Rykw0HCeFjNVkHPSnL/BXbu2zKjAXsph9/3n5Pri4i8Rc6L3hroM0Q9nztCS7H9m4j+hxeAhb1GS2wIhmVPYQfA3nq5JM1Z6BTY1xnvhoiBY4fOjutZAXdTKjDHCCjxczcrH3f/mYcYjm+g7+qk4zHTK+pE320L39/MxqI5alrrKWgCsCuzPDOP0LFPr/YP/2E8AcWHgZVGjEatT6KcLynzkWPU6fjKu26+cZw5DTxz4RRQ+/clm6ixeBw8efZgjNs4K5usjtDEoDM4Zxl+qB/m5mhdMAkg3GqO51G4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(11063799006)(4143699003)(56012099006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eTQ0bzdIekRtWUgyUW5NcWwrVDBHYWh6SlhnSmZXcU5zR3ZVZkE1cy9XcGd3?=
 =?utf-8?B?WFBQbnlqYmdicldqUHdQK1VqZXFYRVcwUW1FeW1EZnFHR3VDYld1d3V0aysx?=
 =?utf-8?B?dHlVRkdCb093MXBxSjU2NllEazFJWjBiMVYybmZwb2lKZ2tiUTVXSGJRWDU5?=
 =?utf-8?B?cEs2RzI3QlJkSEZYMVhOYnFadWlrcmZ6bWUyZldwSWlkVEVOb0dCeU1TYUUy?=
 =?utf-8?B?Y3hzQS90MHhVWElNTFhtZnNjRSt1bU0zd2NSNE9vbjh1c1NScmx1TitRb1Ev?=
 =?utf-8?B?Qy9wc3o3NzBhbHRwbXhkMUlQcWt4cmdva01GMUNrSEZ6WDJMUnVvV2QwMlBE?=
 =?utf-8?B?MkhRSkZJVHBkKzliZ2dGUTAvRFNxWmlzSFQ3OUNVeTRaeTBBMUZJMHFvWTht?=
 =?utf-8?B?SXlFVmJ5MTFjK2lBOThiL1prTmtSeElnenRGRTFpbm1jZlJGOU9qZ1g2d0Jx?=
 =?utf-8?B?Y1NhNVFEakRsZEpHbk9HbDVnS3Vaek04Yko3ZlNMSnd5Ulk5OEtsWUtkZzJI?=
 =?utf-8?B?dGgrVmR6VC9IVXBoL2Y2U3pjS3A1VlNwSDdxYzIvUkRRWk54SW90MFVSNllG?=
 =?utf-8?B?MEltYzJKb1JWZ2lOK0NTOVpENk5PbFd4c1BWbEh3R284cGlTYkhheXo1bUdF?=
 =?utf-8?B?SEQ0a2R6OWJZWS9oRjJrT210VE0xdDFhU0drM2xrR0JZTERkU25TelIyaSsr?=
 =?utf-8?B?WWFPU0I5bjVKRHdDdHhVMjc4MmYwOXRiNFQ2a0Fzc21FZ2Jpby9XT3pqTzUv?=
 =?utf-8?B?RG8xSDNET2hNUkJ0N2xZR3hKS1F3TEpMRkV2Q2xpT3BLYjcxVUFwZi9LQzF2?=
 =?utf-8?B?b2pTR08xNWg4dEh6M0VQL2syaUtVbUNNQTlFMVdieGJtREs2dmxidEJuVjR0?=
 =?utf-8?B?Qjlld242c05rRFY0V25pbS9IV09ubXVDY1VEWFV4UXdtUURSSzlaNDBVR1ZP?=
 =?utf-8?B?MVNnd1hNTG9hakF2YS90Z254WnUzcmJYMTFxTEhIOVlaOUdaRi9mRkNrbXVu?=
 =?utf-8?B?TkR1SHByNG82WjBBWW9xeEw0RVd4YjRtSzRkK0FMTUNZMGVRRHNTWVFoNDVY?=
 =?utf-8?B?NFZnRFVlQS90bHNJOWlaaGNXMGtkRmhsM3FOOG9jTlhBamJRNnNldjI4d3RL?=
 =?utf-8?B?engzRkQxZFlrZml2Tk5RODBpNnUzV2drczE4Q251L3pCNWF5Y2RYcHY1UjNW?=
 =?utf-8?B?eVFtN3cxNS9SOFhqQld2QkpKYkFZbURmR0s5bTdsdGU0VFBHaEQ2czM2Skp6?=
 =?utf-8?B?Nm53cTJVRmdaTVY5SFAwRHZPWU0xS25rbmxrRWp1OUt0NUU5b3dMT2hhWVVF?=
 =?utf-8?B?TnI5bWNGaHNDT2R0bXM2UUpiRDlUZ1hQMDRDYXJzY29SaTFydW5Wek55cWR2?=
 =?utf-8?B?UHJFcHhvMU1sNlJZSW9UNVNhT0Y4Rzd4SDJONGp1RXdrM1RNUDhHRkRLM0J3?=
 =?utf-8?B?T0E1VDNZRUFGYTd3azg0Z0FZdVQrMU1haXkyZWY2YWJ5bUxWRnIxd3gyK01W?=
 =?utf-8?B?RFc1MFhXQVI2VUZaNVVTQ282S1FSa0p6UzZ2WDA5YkV4VXNPbmJ6Ulk1ZnJT?=
 =?utf-8?B?N25LUWV1Y01DVjFTbEhsVUNCbUJHR0Q4UUhZbTZVMzdIVzM5eHFRdG50Tm9o?=
 =?utf-8?B?MVh2SURGMFJLamZ6SlNEbEhlNzN3NUo2ejBTYVdlMWh4a1JjQWtIRlo2emtR?=
 =?utf-8?B?aWFHdW1oc0xTUVJ4bllYTThvUHdlZVZtcjd5TjQwUnV6aWRzWVNoL1V5dk53?=
 =?utf-8?B?U3l2Ri9BaFVQU2tyQWJVRnJ1NjgvWEZ1OVZaZDNic0JDVjFwUThhQnNpMGZl?=
 =?utf-8?B?RzBET3I2bWZRamRyTHJZRk1IWjh2R05UUWhRQmc2aEZmcXBwOGQwKzBiZW9D?=
 =?utf-8?B?WDZxdGRqWWVQVG9kWDF0ZVFReUloemswUW5QTTdoWUVqWUNENVJCZVo4Tk4v?=
 =?utf-8?B?SFhtTGdYYUVvSUNHUlo1TEhwR0JKWjVJeGVPTDhGVDM4V2czNXM2YWZXODM1?=
 =?utf-8?B?RzlKZ2l2NmY1bENVMVFKQnVFSFpKTXo0L2NxeE0zck9DVUEyT2s0bTM1elU3?=
 =?utf-8?B?SWhOTS92a253dVdXM1BUcmM1dXRMOWtYck5rQ1A1bjhCcFp3eFlPM3REUk1U?=
 =?utf-8?B?VG5obmh6dk81ZkJ4OUlpT2NWWGJYRkxNanUzTGI4NGFqc2dRSi9wbnJXbmg4?=
 =?utf-8?B?djZlRUN2OXo0UXN1T25VV01YZUZ6YVpGY3lEdEp1aysrSy9NRjhDYmxhN1pC?=
 =?utf-8?B?a2ZSdGtpWTFvdi9pQ2VManloSjRZeDR1S0wwdHBGZ3FtZlNnaGhYWFltVllW?=
 =?utf-8?Q?7zOfVTfxt4w4NR+B5Z?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f606ec6-6c4e-4e45-4a75-08df5b54ddc0
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:13:36.8194 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pBqMDM+pgNo5LdNy4Te8mYGOlg1/ybq1hXcmDMCW4m9dPdQ5+jA3ApNXDlCtIVqn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4330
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 19:07, Matt Turner wrote:
> On Tue, Dec 15, 2026 at 4:54 AM Christian König
> <christian.koenig@amd.com> wrote:
>> We can't wait for a worker which holds resource locks with the device
>> lock held even when you convert the down_read() into a trylock.
>>
>> That is just fundamental broken as far as I can see.
>>
>> Is amdgpu_pci_remove() already called with the device lock held?
> 
> Yes. device_release_driver_internal() takes it before calling
> ->remove().
> 
> And the trylock didn't fix anything, because the worker still waited
> for the root PD and IB BO reservations in drm_exec.
> amdgpu_userq_vm_validate_and_restore_queue() holds the root PD while it
> takes the reset domain lock, so a PCI reset holding that lock for write
> and waiting for the device lock completes the cycle. That has been
> possible since 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the
> devcoredump").
> 
> v6 has a new patch that makes the worker trylock the root PD and each
> IB's BO, along with the reset domain lock it already trylocked. If any
> of them is busy, that IB's contents are left out of the dump. The
> worker then never waits for a reservation or the reset domain lock, so
> amdgpu_pci_remove() can flush it safely.

Grabbing the VM and BO lock with a trylock is not going to work reliable either. Those locks are contended by command submission and applications cleaning up after they are terminated by a GPU reset.

Instead I think we need to stop waiting for the devcoredump in amdgpu_pci_remove() and make sure that the core dump is wrapped in drm_dev_enter() and drm_dev_exit() so that the underlying device structure can't be freed up before it is finished.

Regards,
Christian.

> 
> Cancelling the worker instead of flushing it wouldn't help, since
> cancel_work_sync() also waits for a worker that is already running.
> 
> Matt

