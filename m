Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B28606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 19:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LPsPgish
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71ECC10EC60;
	Fri,  4 Dec 2026 19:04:46 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012067.outbound.protection.outlook.com
 [40.107.200.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01EAB11312B;
 Fri,  4 Dec 2026 19:04:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iJ/+JgtbA/p/YGa2oNFjGZa14NfplAubvU8FgusadMUqJzd3c5sv/n8hWEEOyuXIgHcVGtt/eC1V+Tw5e2UkfY6yD8KnbxVo1JqVgPbNHEqpK7fgDjAET1xKG7oreesg56EGdv8APM9xr0SvoAXNvsfSH5l0zIIUWfwj8JLPVmx4PByfppF1yFxs6TLbR8m+uSqnihvOshCFyaISgwlJKnpXBiTt4dRBUMeLfog4u3/THUdnZ9Nr1c9ja9yoUP7Pbvs/fBcB7s/miuNC8vhvDTEKUBIYMs3vAb/F1ZpMDH3FfNzCiG1FY/B7aAMxxY39JPtk6Hhx8/ndqLHSecg0Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CjO4NXH+9Im+4sfhL8/LCYpTEEklbtB7sTIpoCx61LQ=;
 b=ySKwKvgbe4JEdDZLmobo1ZwGEHTSrpodXqu8wu27R5zYxBSrfH+7q0uNTgORVi4PWpO9C/6H/M43YAIbeoXtT1iQKHf9Xcm0q5VSc4wDgikFVRicpm20KSofG1D/X1ixaufdnkCLm87ZCd9ZOAtFiDbnmCdWkdhqdVNgoWQNDiQsczQgN/Q0de2ElcWqnuJvOTdPgWAqd1ZIMpo7QFvDd5ww5m8G4iqGgGUyWpgPSxW7SkF6pkAB8NHhnrft4obj5GXe28wMWhXgAiyQIENfV3h0lKyEQJ0czB5KSI6Y9Q4isHKQUdrd4w9e6Iu4uEQ1oigcVcPiY7AEKO6/nqrUXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CjO4NXH+9Im+4sfhL8/LCYpTEEklbtB7sTIpoCx61LQ=;
 b=LPsPgishf2i0fVj3ng2vAiR14Ls+nRon0BuH9CUvlWiUUfDui40yujJiSf7u+yjRRZn0ixO6+t3SUakbx3YuwvALjoYlBAP3CcqtyJ1T99IInEnB09lZbqK+gDUVGz9S5I/oqnjJDcwb2Wb112PA0jo+GAmKXr2wLgCOT1ChZM4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17) by SA3PR12MB706199.namprd12.prod.outlook.com
 (2603:10b6:806:53c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:04:37 +0000
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256]) by CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:04:37 +0000
Message-ID: <fd5718e1-c5fc-44e7-8628-19b29d26e357@amd.com>
Date: Fri, 4 Dec 2026 14:04:35 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drm/amd/display: Document max_gamut_remap_coeff
To: TAKANO Mitsuhiro <takano32@gmail.com>, amd-gfx@lists.freedesktop.org,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Thomas Huth <thuth@redhat.com>, Weijie Yuan <wy@wyuan.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261123122226.4101191-1-takano32@gmail.com>
 <20261123122226.4101191-3-takano32@gmail.com>
Content-Language: en-US
From: George Zhang <george.zhang@amd.com>
In-Reply-To: <20261123122226.4101191-3-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0498.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10c::6) To CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CC6PR12MB857392:EE_|SA3PR12MB706199:EE_
X-MS-Office365-Filtering-Correlation-Id: 731ca90f-92e9-4120-37d3-08df523970de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: h1L5wSlt3vqxU36rAicfBZ5ZydCK6yEJs8phnphf5C4q7BtJGLM2PWVTtrFbAv647M3y/vE4sPZySQJSTGBC091kwYRTj0wjHEUnRr21BiiVIpJzFKaKptBa68oiXjWQ21iD+7ORBHmbnzY0DE4bqDVQYvoLM54xNncTDtZyi0Vo7EO8+oxtU89uDfD6Uq2giWie59c5/qiwWT+GcWZT43KKh3RlxzqEpHXJqRsvAyXmeXMl87Ktk+eHY6MAte1lolvFzAAh+RGWavuX9DL7A/13cW0sUuVxuGte8aN4Dg7nPy5YzgpS2zqu6pNDiJ7P7C7iXIC8wCtOw2tm3NJfQU8t6042YcJze+GYxsuETBC+nEeeBctmEcONGx3ZUn4fXDChxeXmseLAawr0aTBPUXpCWiK6Jj70p/CJuL+RXPUMi/9xPz/88pkuuUvWMS1NSrZrwj/d2bFgDP4IZ/DKcoxgaRtiV29R2CaQ15aLLNfYuKZXbUa2xEtB4S+RDcx8zR/q0bsTpdkwDLnyecxb17UdvdVsMP/L2azzNsRgAtUCnWDzyaqk3RFDS7clixPQitahJCAG1vCp/hpsvrmkAyY6HLDWaQuEfwE/zp8G40m626+BHIjTNmBj9kDbQNsg
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CC6PR12MB857392.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z0dLQTdnTVY1VHhwSWJCQTFCQ1FQTXN5VU8zRUlRYlVYUGdWUVpZdENSNk4z?=
 =?utf-8?B?SEoxRVQybFJGbm1mT2xIT054UUdKYVJ5dXN5TTVjYjRoM1NNV3REbDYydmgv?=
 =?utf-8?B?ZzNBOCs5LzZtNjEyZ21wb2h1TjBoRWNrRHVBeVdHNlozblE3ckRPMEhqSDZZ?=
 =?utf-8?B?c1FrVlZhTVJRUkdXM3hRUk5xblpIOVhHM05RNE16ZmE0bG53YUVuaGl1YWdX?=
 =?utf-8?B?bC9sbnlqSmhKYWtIOVE1cFBUcHpHSDkzdVZpbE1zYVFncXMxeGdpL1lmdVRQ?=
 =?utf-8?B?WUZJRkRockM5WEx0RThKUFN0d3QrazJGWDZ3T1RTTkpvL0JqaXFqNXh1YVVx?=
 =?utf-8?B?KzlORmlJcTY0L3AvN3pQNm1nRmtZSUp0NjE4cjZKRUtMWjdGRXdnTW1ET3pU?=
 =?utf-8?B?MHRnbklRaHZ2ZXBPdHlCOU5aSUlmMG5waTJjdzZ6b21BdGFPZlBxRVdlWTB2?=
 =?utf-8?B?UDdKVmZxeVA4VmVieVNUY1JKc2g2ZGUvTHd2ZE82bUlrdnNBSHR5anBVVFhR?=
 =?utf-8?B?TDVBdVc0Nm81L0RRY1pmZ3dKU24veFowM0F4SlhPa2RRM3M1WVg4c0hwc20v?=
 =?utf-8?B?ZHQ4ZTgvQU51MkY4eTk1OFh4cmZlNVNPMWVBZjNxZTlqcHdGdGVpU0lWLzYx?=
 =?utf-8?B?aGM0azZYNUdsK3RudldDU1Rha3RvZWtrR1RkbGlKSzRiWEpFVUxiRWVmYkti?=
 =?utf-8?B?ZnQ1Z2ZMYTU3RWhMMmlwVVl2ZEtLNHNGdHd4dDl6VCtuSjlCbmhab29wUlE1?=
 =?utf-8?B?d09wb1h5YUROdXFnend0bEZod04vcXBaYjQ4RTNCZjJtTzlESUFlTDIxeERZ?=
 =?utf-8?B?WlBKdTdmSFl3QWtSQkZ0UTVSY0puV1o2VXY3aUJ5K09HUjNJVkEvSzNBL2Y1?=
 =?utf-8?B?aXN5SklGRXVqS0VCa0hNMUVvSzB5cmszMmZ2VmJGRTQ0TDU5S3pnbUlNanNU?=
 =?utf-8?B?UzRFOC81bWtxak1pTy9EVjdRS0VuWXU5QjM0TGs3RUlJWmEvZkM4R2M0MWtG?=
 =?utf-8?B?RVQ4YWJMQVRjNHpKejBxeDJwRUFzNTMvNktRT3RkWVd1WjU1UjlveTRDck1x?=
 =?utf-8?B?ZjFUaHFQSDlnS09lSFFRa3Z2U2I2UVk5a0JwT2VlWG9yUDEvKy9uSWFCczBJ?=
 =?utf-8?B?dzNoYkhiNkZpeFlUTkVXRnErOEhVMWNBejVvNzNvcnlGMXByYzlkaDRkSlBZ?=
 =?utf-8?B?clRmdG5BaHY2RVFGdzhrN3haWnhFTDZCQmFJdmRoTDRIRGNUT3hvOC9HQi9T?=
 =?utf-8?B?aEtDZ2c2Mis5L1FCZXo5M05LbDF6ZTh6Q0JyYmtzVk9Zd05uR1poRmpjWGY0?=
 =?utf-8?B?UmxORHpJWmYrTHQxemVFTllyZGFRcVA4cnhJeVVyWk56V3hPSG11d3NhTUoy?=
 =?utf-8?B?OFo5QTgvZ1JwY09vWlB5MjFwWGV5NmdqVjZES05zak9uU0RVYlFhc2V3M0NQ?=
 =?utf-8?B?NjltaFI4bk5oOXBoa2RIbXFlU203Q3JpMFAyK2ZKTTVPVEdJQnk3ZFNHWGhM?=
 =?utf-8?B?RWpxTkk4WUNOVkhTeStkRWRYZXZvc3ZDb0FsY0dORzIvOGpFR2JZczlRTVZk?=
 =?utf-8?B?Yjlxc0dFWW5saUkwSEZmQ3VYck40cWcrak9YSHFyYnhvd25MMXdjalNXR0I0?=
 =?utf-8?B?dDN6aFdPblU2Y1NsUWJsOWQ4ZE5tb1dSQzZ4bVBjNEhMeXJQeGRKcEdpM0Zo?=
 =?utf-8?B?a0RlWTJYaG1RbWhvNDUrL0JQVG9DUU90b3FYQ2xXYS84RFROS3Jnbm55THdT?=
 =?utf-8?B?anZ3aHB1V21uWEtIYkg3K0k4TlJNZmgzOE5QLzc0cXZIa2thalZEY3dxS0dk?=
 =?utf-8?B?ditDRVM4aE1Xd3NVdTVMU3pmcFFWak9sTUZOVG1oMVMrRjM5VjNuNjFaZ3Rs?=
 =?utf-8?B?LzRGYTdyZEk0ZFlMVis3c0VPYXRVeVZEeDZkblhkK25obzRlbTN6TEZESXMv?=
 =?utf-8?B?VXJpMGoxR2l6djFWM2N4NHNZZW9qczVGeXVBU21vR0JkVkVMdmY1amdwZlk1?=
 =?utf-8?B?REd1WTVBbEhLUWovOEpWK2pzcEpsYmtSZVVUdEZ2Wnl5STBheW5rdkt2ekJl?=
 =?utf-8?B?M2VTdGxGSWNKejY0aWFWNmNvNTZ1SE8yMG9leXk3TFQrTnB3Mnp3L25YMzFL?=
 =?utf-8?B?dGE0RW1zcWU3QkNrTGdRanNwMjlYUUNPUk56ZmFXdFE3U00wMlRLRUFsa0RV?=
 =?utf-8?B?QnFEeG1JeHMvSGFoUm05WVFPR2tVeVpYcHllUWVCbnM5WjBjVisrYmZHOHN2?=
 =?utf-8?B?TW1hVFlQOWlXMk9NZE91U3lIM2k0aU0yWjgzNkdXQ01sR3JzQSswUFNpT3Ar?=
 =?utf-8?B?cjg1MWhVamh5SU5sZDVOOEhkQjhKMkZoZmNqNEc2SDdyUk93UTZKQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 731ca90f-92e9-4120-37d3-08df523970de
X-MS-Exchange-CrossTenant-AuthSource: CC6PR12MB857392.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:04:37.1118 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4m6aTUG11/UkdxphymRmP3m2OlNrRdL8Pqk4bI3meQ3wDm+b6Mk0wiKGf/2OypfFO6IzAKfQv8Oim2wpaGg7Kg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB706199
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/23/26 07:22, TAKANO Mitsuhiro wrote:
> [Some people who received this message don't often get email from takano32@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> kernel-doc reports:
> 
>    dc.h:329 struct member 'max_gamut_remap_coeff' not described in
>    'mpc_color_caps'
> 
> The 17 resource files that set dc->caps.color.mpc.gamut_remap to 1 also
> set the member to dc_fixpt_from_fraction(S3D12_MAX, DIVIDER); the other
> ten leave it at zero, and the comment of mpc_color_caps does not mention
> it.  Describe it.
> 
> Fixes: 1c5e6cd8291f ("drm/amd/display: adjust floating point format for gamut remap when needed")
> Link: https://lore.kernel.org/all/ec4d7cff-d23a-46d1-b245-921f442b9a7b@redhat.com/
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

Reviewed-by: George Zhang <george.zhang@amd.com>

> ---
> v2: the AI disclosure moved out of the commit message, as Weijie Yuan
> suggested; no change to the diff.
> 
> Written with Hermes Agent, an LLM assistant; I reviewed it and ran kernel-doc
> on the file before and after the change.
> 
>   drivers/gpu/drm/amd/display/dc/dc.h | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
> index debdd69bbe4e..32bf87fed40d 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -314,6 +314,7 @@ struct lut3d_caps {
>    * @mcm_3d_lut_caps: HW support cap for MCM LUT memory
>    * @rmcm_3d_lut_caps: HW support cap for RMCM LUT memory
>    * @preblend: whether color manager supports preblend with MPC
> + * @max_gamut_remap_coeff: largest gamut remap coefficient the MPC supports
>    */
>   struct mpc_color_caps {
>          uint16_t gamut_remap : 1;
> --
> 2.53.0

