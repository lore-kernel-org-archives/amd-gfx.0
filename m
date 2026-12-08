Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9422F606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFbznRQM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 290C910FD12;
	Tue,  8 Dec 2026 16:53:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6FDB10FD12
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:53:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AFA5940B92;
 Tue,  8 Dec 2026 16:53:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB5D1F00A07;
 Tue,  8 Dec 2026 16:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796748780;
 bh=AE4yjHTQwFFcCt5Z03XTTzuiUbB88Sy5z4pKJjVFKjk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JFbznRQMVg3N+xLdckvTpG4mCYKxxzYJOj/c/sJ03iYSrwXD1IjCDUXYmbgOuIndG
 MT7D+zGYAuG2nzBbd4ktXwRhKwXzIy8tBlsl3C5ovbkcTnMN57rxbhEGgdu3BNMx3+
 q0THAR+16W5TtV4bX0ffmxWnzAm33++IjYwQ3zm1leiRu7NDiJOqeuubJmSQcNnzGc
 tRfzNUuBrXUvtHWVylUHmD3RYBjxYhWD9qO2PJ0Zxg42rerjs6e2kXQy7PsYIyQif8
 vMwRRSaqt4QCpaIZGLfDCnAAUQgIHYCvSTUQWcyWrGtHq2oHzljpMZGhWfCyvVpyNE
 Kjkt9SrZvK38w==
Message-ID: <sashiko-outbox-257105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] drm/amdgpu: update table info retrieval from
 discovery binary
To: "Frank Min" <Frank.Min@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208162921.1228495-3-Frank.Min@amd.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
 <20261208162921.1228495-3-Frank.Min@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:53:00 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdgpu: v2 stack OOB in amdgpu_discovery_refresh_nps_info()
- [Medium] drm/amdgpu: OOB read in
  amdgpu_discovery_get_table_info_from_bin()
- [Medium] drm/amdgpu: omitted HARVEST_INFO leaves umc.active_mask zero
- [Medium] drm/amdgpu: unconditional v2 table_id lookup drops tables on
  older v2 blobs
--

commit 069514b4d0829269f575c454af17fbd634cd9cb7
Author: Frank Min <Frank.Min@amd.com>

drm/amdgpu: update table info retrieval from discovery binary

This commit updates v2 IP discovery table lookup to search table_list by
table_id instead of using a fixed index, converts version_major with
le16_to_cpu(), and allows non-IP_DISCOVERY tables to be absent during
table validation.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 495a4e966d229..1e839db83392e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -607,11 +607,21 @@ amdgpu_discovery_get_table_info_from_bin(uint8_t *d=
iscovery_bin,
>  {
>  	struct binary_header *bhdr =3D (struct binary_header *)discovery_bin;
>  	struct binary_header_v2 *bhdrv2;
> +	uint16_t num_tables, i;
> =20
> -	switch (bhdr->version_major) {
> +	switch (le16_to_cpu(bhdr->version_major)) {
>  	case 2:
>  		bhdrv2 =3D (struct binary_header_v2 *)discovery_bin;
> -		return &bhdrv2->table_list[table_id];
> +		num_tables =3D le16_to_cpu(bhdrv2->num_tables);
> +		if (struct_size(bhdrv2, table_list, num_tables) >
> +		    le16_to_cpu(bhdrv2->binary_size))
> +			return NULL;

[Severity: Medium]
Can this loop read past the end of discovery_bin when bhdrv2->binary_size
exceeds the allocated buffer?

bhdrv2->binary_size is a 16-bit field (up to 65535 bytes) that is never
checked against adev->discovery.size (default 10240 bytes in
amdgpu_discovery_get_tmr_info()).  Even on valid SR-IOV v2 binaries up to
16384 bytes, amdgpu_discovery_sysfs_early_init() only copies
DISCOVERY_TMR_SIZE (10240 bytes) before calling this helper.

A large binary_size and num_tables (for example via amdgpu.discovery=3D2
firmware or a truncated SR-IOV sysfs copy) causes a slab out-of-bounds
read past discovery_bin.  Passing the actual buffer size to
amdgpu_discovery_get_table_info_from_bin() and bounding the scan by
min(buf_size, le16_to_cpu(bhdrv2->binary_size)) would prevent this.

> +
> +		for (i =3D 0; i < num_tables; i++)
> +			if (le16_to_cpu(bhdrv2->table_list[i].table_id) =3D=3D table_id)
> +				return &bhdrv2->table_list[i];

[Severity: Medium]
Will this break v2 discovery binaries whose table_info entries still have
table_id zeroed?

Commit d0c647a6aae2 ("drm/amdgpu/discovery: support new discovery binary
header") introduced binary_header_v2 with bytes 6..7 as padding and
fixed-index lookup, and commit 83d463dddd9d ("drm/amdgpu: update mem rsv
table") later renamed that field to table_id without bumping version_major.

On a zero-padded v2 binary, IP_DISCOVERY (0) still matches table_list[0],
so probe succeeds while GC, HARVEST_INFO, MALL_INFO, VCN_INFO, NPS_INFO,
and MEM_RESERVED_INFO are silently dropped without an error log.

> +
> +		return NULL;
>  	case 1:
>  	case 0:
>  		return &bhdr->table_list[table_id];

[Severity: High]
Should amdgpu_discovery_refresh_nps_info() also be updated for the v2
header layout and le16_to_cpu(bhdr.version_major)?

It is the only other binary_header_v2 parser in the driver.  It declares
struct binary_header_v2 bhdrv2 on the stack, reads only sizeof(bhdrv2)
(16 bytes, zero table_list entries because table_list[] is a flexible
array), and indexes bhdrv2.table_list[NPS_INFO] directly:

drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:amdgpu_discovery_refresh_nps_=
info() {
    ...
	switch (bhdr.version_major) {
	case 2:
		amdgpu_device_vram_access(adev, pos, &bhdrv2, sizeof(bhdrv2), false);
		offset =3D le16_to_cpu(bhdrv2.table_list[NPS_INFO].offset);
		checksum =3D le16_to_cpu(bhdrv2.table_list[NPS_INFO].checksum);
		break;
    ...
}

On a GPU with a v2 discovery binary, an NPS memory-partition mode switch
triggers a stack out-of-bounds read past bhdrv2 and uses uninitialized
stack bytes as the VRAM offset and checksum.  In addition, the checksum
call later in amdgpu_discovery_refresh_nps_info() passes
le32_to_cpu(nhdr->size_bytes) without checking it against
sizeof(*nps_data).

Reading the v2 header and its table_list entries into a properly sized
buffer, reusing amdgpu_discovery_get_table_info_from_bin(), and bounding
nhdr->size_bytes against sizeof(*nps_data) would fix both issues.

[ ... ]

> @@ -642,15 +652,22 @@ static int amdgpu_discovery_table_check(struct amdg=
pu_device *adev,
>  					uint8_t *discovery_bin,
>  					uint16_t table_id)
>  {
> -	int r, act_val, exp_val, table_size;
> +	int act_val, exp_val, table_size;
>  	uint16_t offset, checksum;
>  	struct table_info *info;
>  	bool check_table =3D true;
>  	char *table_name;
> =20
> -	r =3D amdgpu_discovery_get_table_info(adev, &info, table_id);
> -	if (r)
> -		return r;
> +	info =3D amdgpu_discovery_get_table_info_from_bin(discovery_bin, table_=
id);
> +	if (!info) {
> +		if (table_id !=3D IP_DISCOVERY)
> +			return 0;

[Severity: Medium]
What happens to adev->umc.active_mask when a v2 discovery binary omits
HARVEST_INFO?

amdgpu_discovery_read_from_harvest_table() returns early when
amdgpu_discovery_get_table_info() does not find HARVEST_INFO, skipping
the only assignment to adev->umc.active_mask in the driver.  On an
unharvested v2 part without HARVEST_INFO, adev->umc.active_mask stays 0
while adev->umc.node_inst_num is non-zero, so UMC RAS/ECC loops such as
amdgpu_umc_loop_channels() run zero iterations and HBM thermal reporting
reads 0.

Initializing adev->umc.active_mask from adev->umc.node_inst_num before
the early return and only masking off harvested bits when HARVEST_INFO
is present would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208162921.1228=
495-1-Frank.Min@amd.com?part=3D3
