Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C57C606A686
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 13:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ubuntu.com header.i=@ubuntu.com header.a=rsa-sha256 header.s=fe-953a8a3ca9 header.b=ifRSsphz;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=QjtOZvYw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D8C610E1FD;
	Sat,  2 Jan 2027 13:02:40 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85A0610E2F6
 for <amd-gfx@lists.freedesktop.org>; Sat,  2 Jan 2027 13:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ubuntu.com;
 h=In-Reply-To: References: Cc: To: From: Subject: Message-Id: Date:
 Content-Type: Content-Transfer-Encoding: Mime-Version: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-953a8a3ca9; t=1798894948;
 bh=9a3oW5JUyTh86UHfqXNNBtqp1FlNBkgLl8/uKwc7kiM=;
 b=ifRSsphz1J/rUSpmozAI7/88xdhOBgtlnRu8qcvln1yrZ+Bhvuhl4DH6Qg2GqNTRE4FWjk5CA
 8fxpw+eCnfPW4DgKD0qVYquTK1RevvM4oMqNFG7GSJtg9ZVV9ltkhQfamlI3ZExjMO0mhZqymWf
 LYeTATGPxGfcWScZE1Ajc9K+PnHltAJRKkmhX0vcX5ertZ16T55AtLpPRggEFxO/kYnJaMkHOYc
 XNt/2mhNmCJntIvkPcyXdNU+5an0aFS4OPq2ObAQFnA7JshqLVJ9VB/DEx49wS1/duJcRr8P5mF
 dOV7R+EaIFRb6bdS1y6RZqMVYiZWtGrIuXoe0BhncjhA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=In-Reply-To: References: Cc: To: From: Subject: Message-Id: Date:
 Content-Type: Content-Transfer-Encoding: Mime-Version: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1798894948;
 bh=9a3oW5JUyTh86UHfqXNNBtqp1FlNBkgLl8/uKwc7kiM=;
 b=QjtOZvYwydhxjeFvnexAOeJak4pbA6n+HfL4CpQGzvhjV0ucIqOzGWRerpl22mqZtGClDqEJb
 9uR7Rs91/P0UDDM8VVNaWjx+ekWF3FPU2wdYQJxMByxQkVkhin+4p5G7YA/Kzsp6hGOZAK+2EMD
 kNBOUDmdd2Cnx4BzqOObemA=
CFBL-Feedback-ID: 6b38f5234b28556e13bebaad:586524058462a03a078a68576a84c533
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b38f5234b28556e13bebaad
X-Forward-Email-Sender: rfc822; jpeisach@ubuntu.com, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.20.0
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=flowed
Date: Sat, 02 Jan 2027 08:01:20 -0500
Message-Id: <DO0N0JL2LKW4.2PT9F6N21TKZ9@ubuntu.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: update table info retrieval from
 discovery binary
From: "Joshua Peisach" <jpeisach@ubuntu.com>
To: "Alex Deucher" <alexander.deucher@amd.com>,
 <amd-gfx@lists.freedesktop.org>, <frank.min@amd.com>,
 <Hawking.Zhang@amd.com>
Cc: "Frank Min" <Frank.Min@amd.com>, "amd-gfx"
 <amd-gfx-bounces@lists.freedesktop.org>
X-Mailer: aerc 0.22.1
References: <20261105000525.3850296-1-alexander.deucher@amd.com>
 <20261105000525.3850296-2-alexander.deucher@amd.com>
In-Reply-To: <20261105000525.3850296-2-alexander.deucher@amd.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Nov 4, 2026 at 7:05 PM EST, Alex Deucher wrote:
> From: Frank Min <Frank.Min@amd.com>
>
> Update table info retrieval from discovery binary to align with
> discovery table update.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 47 +++++++++++++------
>  1 file changed, 33 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 79a2b1268b23a..351a1e61f525e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -604,18 +604,36 @@ amdgpu_discovery_get_table_info_from_bin(uint8_t *d=
iscovery_bin,
>  					 uint16_t table_id)
>  {
>  	struct binary_header *bhdr =3D (struct binary_header *)discovery_bin;
> -	struct binary_header_v2 *bhdrv2;
> -
> -	switch (bhdr->version_major) {
> -	case 2:
> -		bhdrv2 =3D (struct binary_header_v2 *)discovery_bin;
> -		return &bhdrv2->table_list[table_id];
> -	case 1:
> +	struct binary_header_v2 *bhdrv2 =3D (struct binary_header_v2 *)discover=
y_bin;
> +	uint16_t version =3D le16_to_cpu(bhdr->version_major);
> +	uint16_t binary_size =3D le16_to_cpu(bhdr->binary_size);
> +	struct table_info *table_list;
> +	uint16_t num_tables, i;
> +	size_t table_offset;
> +
> +	switch (version) {
>  	case 0:
> -		return &bhdr->table_list[table_id];
> +	case 1:
> +		table_list =3D bhdr->table_list;
> +		num_tables =3D ARRAY_SIZE(bhdr->table_list);
> +		break;
> +	case 2:
> +		table_list =3D bhdrv2->table_list;
> +		num_tables =3D le16_to_cpu(bhdrv2->num_tables);
> +		break;
>  	default:
>  		return NULL;
>  	}
> +
> +	table_offset =3D (uint8_t *)table_list - discovery_bin;
> +	if (table_offset + num_tables * sizeof(*table_list) > binary_size)
> +		return NULL;
> +
> +	for (i =3D 0; i < num_tables; i++)
> +		if (le16_to_cpu(table_list[i].table_id) =3D=3D table_id)
> +			return &table_list[i];
> +
> +	return NULL;
>  }
> =20
>  static int amdgpu_discovery_get_table_info(struct amdgpu_device *adev,
> @@ -628,8 +646,8 @@ static int amdgpu_discovery_get_table_info(struct amd=
gpu_device *adev,
>  	*info =3D amdgpu_discovery_get_table_info_from_bin(adev->discovery.bin,
>  							 table_id);
>  	if (!*info) {
> -		dev_err(adev->dev, "Invalid ip discovery table version %d\n",
> -			bhdr->version_major);
> +		dev_err(adev->dev, "Not found table for header version %d table id %d\=
n",
> +			bhdr->version_major, table_id);
>  		return -EINVAL;
>  	}
> =20
> @@ -640,15 +658,16 @@ static int amdgpu_discovery_table_check(struct amdg=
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
> +	if (!info)
> +		return 0;
> +
>  	offset =3D le16_to_cpu(info->offset);
>  	checksum =3D le16_to_cpu(info->checksum);
> =20


Hi,

Did this patch actually ever get applied? In -next I see the new
RSV_TABLE entry (in the 1st part of the patchset), but not the code
that goes along with the 2nd.

I think it may explain why I'm getting:
amdgpu: invalid ip discovery table id 6 specified

Is there a reason this patch was not applied?

-Josh
