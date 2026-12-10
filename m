Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04645606A6BC
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gF8Ra3CP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 971B3112E41;
	Thu, 10 Dec 2026 20:01:11 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011070.outbound.protection.outlook.com
 [40.93.194.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D7FF112E4A;
 Thu, 10 Dec 2026 20:01:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c95oIyzlq78xs+zY86rPG49Klp/ukw5flLMmXOlhRXpKoLYNYrDTRTuLNSA+7OYaLwhdRqQ9gLaO1LxMKX7OJC2Zldei8/WLw4SnMadoP3RUOIVdvIVPtW+96vI2weCt6+koG+gmhgPkQi9SFtKoUKR1HBORH9o5QZ3Q2c+OFtoGkN54Rz9yj/9FQUj/yL6ApqOo4mD72XlffO+rDE3VBP5FpKoe2yvRG1zZl2xz0o00+miXB/YxeeTdSoWDOmmXntdxLm9zO/1i9w2MxEHpBVvAEPefsFijpmDoFYXD7OeFwRzsP1hE40cPvLVHyixpgD5f8woC/ZTs20DLo1mNhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=evjkYQmZRJWTqwvgIoRcu74kgHl2SQrl43+jFxSBhCw=;
 b=hpLGArXyUeobcN0Gf60I4DvW5nFweHJ20oG8RRnwe4IVrR0oDlpVD+Kjz3F6I2Mv8G5PntY0kRe+5ufUfmxw0atE6mx15RUFZspZg7gFJ34/iW1UAZHCRlLggFEZdzbISX42/5BR9ncmzT8G0LyUn1N3dF2KsSOOI5G6igOWKagTBoMMy4RwqGkdgkQk9L8/EOzQKLPqIchqk+Z2QtQ3kO+w58V5gJULu0VrYrfnmQ3i25ZGNugeYW4ifS87YXmfvd5uU4eGfISkHIRPDPZbuPMbBz+P1BGgR9YLnZnQq62HS72NkuDabSiJ5M9+3m6atLpxI+YEGyKKmQ6lqe3D/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=evjkYQmZRJWTqwvgIoRcu74kgHl2SQrl43+jFxSBhCw=;
 b=gF8Ra3CPMl4OeKD4npN8ACsm3cbBPsdNhWSwg7kGqrBPOTyrrVwGBPYQz45F0z5FxGSfTlYULdvec2l+E5r9PNfmGmngkGWEDh1l5f+y9dUNY+lJzEZX+La0NMs1WWxlfE2aA5ShUVv4tWwlmjLqhj8bF84r0oUrvAXEzkZyBcQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 CY5PR12MB6155.namprd12.prod.outlook.com (2603:10b6:930:25::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Thu, 10 Dec 2026 20:00:43 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:00:42 +0000
Message-ID: <b5bf2eee-c4d4-4694-ae8b-3585e582eb1f@amd.com>
Date: Thu, 10 Dec 2026 14:00:38 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/7] drm: add a generic dev_type sysfs attribute
Content-Language: en-US
To: Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Min Ma <mamin506@gmail.com>,
 Lizhi Hou <lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>,
 amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR07CA0026.namprd07.prod.outlook.com
 (2603:10b6:610:32::31) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|CY5PR12MB6155:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c43a4b6-8ad9-4019-4d27-08df56f844c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|366016|1800799024|56012099006|4143699003|11063799006|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: HUyaSe8kRQDVx6w/pJ7hCpoKHak/Iyf56HqBKy3u+5Qv1lrRlOnlHNYi/xv6tJlJ7lokyNj0xBv9nFFxQ0DnQwis+fVSpmHLdrTXgPLCO5mhHEO5lSoqH6Y1YQ5woJdeXayCU9Q6/GUAe1nxMdWtLYlRdR21TYVpY7BFtW412xoMDMnmYwnmqoe3WdZcqk4T3C/UWtOrcTMUAu2cDvCO6PZMcY0fuszPxDgj5W3dKOKNT/4gDkl6S8tNLsImis/4Ee4qHLSuwIwVE0PxeNhNP4aIPh/YiTiAeSvGr55tQJjs9UDWuUAP//1avlSr5hnK7Ityw8sBY4vN/CwmIVurrDu92ewt7q/iyVtCbj2PGuo7KoLB1y9mnujAYCo9l1TLtBS2mbhvZJi2vh/8qnszSHAXZM8Ju2UZs0tg5fMMSeSV4keHGEMNk/BFQSya48DB+8sddzdLc1WrxxwFUoT7R9PFzv9Z5noeygvZr37+Ugyn+B7QLAI9LvuzeFxiFnmBQFfBVnxmSKEsSzgHmlRUpbYuLPcWE55Ici/fcr1mBVI7RXDctcSY1yEomGF9X1kVCusxMtDP3i0Yos5DIS8N+h6VTTSkF86RBoq8Ufym1BLW2h86ts+mtJEPCK7WFWxemBu3gEvRQe0U22pxzkTndNJwOA4djUpw233ZaFpyv8M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHptMVlDelhpbXhmWHBNU2F2eGtOSk0vMUtzbWU1WWVEUnlZT0pNZnI3TFNm?=
 =?utf-8?B?aisxK0lNdC9zMjFjbnB2b1VKTG1zQmEwUE9JYnZZcmZERUJTc3h2L3ZtcUVu?=
 =?utf-8?B?NXNuRWFzNG1vbmx6dFJ6ZDB5UUNzUDlKQ3RlcHFsYi95VzBFYnBMMk9sdFlL?=
 =?utf-8?B?VGM4Y2ROREpoWmNYMlFaNEhuWXJjQVo4d2V6YnNKelJpU3RmNXVrOWNSNHNX?=
 =?utf-8?B?cmJyUXByYXBGcGNrMTN6enlvWjhkUWp2UUc0MTJWWk5sSU5FUFppaUhYV3RX?=
 =?utf-8?B?OTBQMitaMGFTVlZSV3NhdmxMMTRVVUFuTVlNODc3RXdGMEZKczIwdStMNFZG?=
 =?utf-8?B?d3F5QzRpVkN5cEFLdG1EdkJ2ZWthZTd3WTI1T2RBdXp2M1ZUMndRazhtaGYw?=
 =?utf-8?B?d3o2ak9mUFdneEJvOXNqQ1YxUnNESHllNkl1aWIvbWRGTTBxYnVQbFlLQ2g1?=
 =?utf-8?B?c0NjTUxzUGVFVHdsWFA5S2tuaXR4aVlMSG1CYzRKKzNZQkhMLzRjb01QQ3hz?=
 =?utf-8?B?V2VNOS9aSmhWcHBqWjJzMTNqaWFRYjRNaklKVzVEZGZuVCtpRUhUc0JWSk5r?=
 =?utf-8?B?WFFIR0IxS0VCNFk3K3BUOTREdDRQRzFCZW9sZERqSDB2MnJZY0lmSDJ2Szlk?=
 =?utf-8?B?L1JQTlVqQkE4WFNWbzVLUHZ6U1czUUppSnBhc0g2ZVRDaHJ1M1BZZDNGWkNM?=
 =?utf-8?B?aXBSOUI2a0RTR0R3YVNaTEwxUnh6SzhGVUM0ZzdVSjhvQ2xPMjA4QzY5bDBC?=
 =?utf-8?B?WFUrYnVsWFEyQjZ1QmhjQzk2aU5aQ0swQzIraDYwSFR4OEwwWXh1bnYrZ3Bn?=
 =?utf-8?B?RzdGMUQvdWU0L29QMmxQeWllVldBaGdZNytPMUppR01lSjJ3Nk9EalFYa1g0?=
 =?utf-8?B?NUJGOFlRRDJYamYvd3RGbCsvTGR3eExBQ0VkTVNKUXVWL2k5dGM0R1FXQXFW?=
 =?utf-8?B?RjZuRWxtYm9MY1YyRmxjUStHaW9ERUNXQk83b1Z1b2Zvc0J1dW5aWVdJOWVT?=
 =?utf-8?B?dWZjQmxYNTVqWDluRXRXK1dWQlFMeitXbHlWakhJK3RvZ3JEa1lUYkhSenl3?=
 =?utf-8?B?WmRsQmU3QXFaZ1dMU3BKOTMzQlhnbmJMTk9NNTJmeXQxWVpZZktkVEpBM3lM?=
 =?utf-8?B?RjEydHMvSzRRVWIrckZocSsvZi9sdHkrRVdjRzVMelZLeUFOS0c5TEVSOENS?=
 =?utf-8?B?N1luL1AxenZleHJGdWJOUGtibkpCQVg5VUd6eFpQZjVnaXFURUtnQkpxTE5P?=
 =?utf-8?B?eTVGSHZnZzdOWWNEbjRJRkVFSlN2Y25TZjg5dUt2cFh6ZTFlTTM3L29VRmEw?=
 =?utf-8?B?WlVkMVJBSXpLV1oxcjg1b3NpYVkycHF3Nkp4REpqMy9xRGJXNGdRTUl3eVhB?=
 =?utf-8?B?elpGOFF4dldocnJ3Wko0NnZxb0tyTW9MQUVKM3pIL3NHNGZHb1lGY016SFl6?=
 =?utf-8?B?WWRrU282czFOdDM3ZTVkaFRnZTdWbkwyeXEyV1cwdittY1VhTjFpWVpsL0NT?=
 =?utf-8?B?Q0Frc1lDZ0JocUUvQ2NPVGhHcHA3Nk1HWnZjbTRUQTdkdDBWbHF6c29TL1dH?=
 =?utf-8?B?ZmtXVEUwY2lzc2NLZ3M3Mlp5MzFValhHRXExYUJGU05qWGlLUDVvSlhVN0JJ?=
 =?utf-8?B?YVZOaCswZjAvRGQrR3NMMmxqOW94VFp3VjlzZk1xVk5IRmVHZTlqN0E5cUpQ?=
 =?utf-8?B?R2RvY1cwK3MvSmlEUktRczdpRDdsZ0kxSEMzcXdQY1VIazJKUXpTSjZST2FO?=
 =?utf-8?B?NGhRN3VzK3dFS1RlbWppMnpndVZwaGhyQis5WU80TkxxRHNaZ2hocURrc2JT?=
 =?utf-8?B?RnBUVzh0eFlGdFFvblQzYkNON1dEWVRFYXFHWjN3cTg0RXNSQ1NneWpvUmVN?=
 =?utf-8?B?TlEvZm1nN05sem9SUnM3R1BzY241SkhjMk9pczJXSEgwOUhpUWo4SGdic2RN?=
 =?utf-8?B?VEpJNHpmaDZDdDhZbmpqS0lTaUs2Mkphdi85eXlGN1FBVkYvYWl3UTl1S1ls?=
 =?utf-8?B?T0l6R1c3ZndNcm9yOHk1b2RLQVdIS0tJMVRXU09qWmcwdEs3MUFOcWpQN1N1?=
 =?utf-8?B?WEVWUHROWmFOWFY0cDljbFExUlVZcklVTzNzdEZ0S3M3OVNFU2dqbjMyNkxD?=
 =?utf-8?B?ZzBQVU5IYTY4eXd4cjhuNlAxcjE5WmZoZ0dmOEJhdGNsZ21EZTRxVk1BVk05?=
 =?utf-8?B?Yk9NOGlPQmsyS2R3NzN4dlJ1ckRpTlV4eHpVU3lIQU11WExqTFdycStlWGNK?=
 =?utf-8?B?Si9ackY3bnJzQjltZGZ2N3JxZTQxN0JOM2thb29LN1Z3K21GN0hjSkJqWldI?=
 =?utf-8?Q?9+kzuRntCOYaOZta06?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c43a4b6-8ad9-4019-4d27-08df56f844c0
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:00:42.1084 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xVr3o+aB511pZzVGQwyR9on/XMWdPKoOpknYPGmLKLGk9C56HVAvfSmCsc3O5ILJewIAFiI8mdvMVOulTFNkvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6155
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 13:51, Danilo Krummrich wrote:
> On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
>> Userspace has no generic way to tell whether a DRM device is a
>> discrete or an integrated one.  This series adds a dev_type file on
>> the card, render and accel nodes that reads "integrated" or "discrete",
>> and has amdgpu, i915, xe, radeon, nouveau and amdxdna report it.
> 
> The series leaves the Rust DRM core code and drivers behind, do you mind adding
> it? It should be an argument of drm::Registration::new().
> 
> Thanks,
> Danilo

I don't mind putting in the DRM core rust changes, but I'm going to need 
some help.

I checked with an LLM and it thinks
* all 'nova' supported GPUs are discrete
* all 'tyr' GPUs integrated

Is that true?  If so I'll add those in the next spin.  If it's not true, 
how do you tell?

If no one is sure, I'll just add core code and someone can fill those 
out later.
