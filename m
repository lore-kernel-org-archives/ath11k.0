Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC821606A31D
	for <ath11k@archiver.kernel.org>; Thu, 17 Dec 2026 11:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XMc+xZMc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mx6PrKN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QzneSSs7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pYrCSJfAkU+4TfxGiO19yR8GX42KZPZkBepV8zYU3nM=; b=XMc+xZMcDBegp5
	YmfZGkNL2NUB1ljbIok0F9FiLKNxB6FAgXQrBzyajJL7oErCV3+BgWBmxZwAjtQStB/zUUcpJ9w3d
	TwGGs+z1mVCZvCdPSsD/CbYw4DrzoOzN6hkQ/b9K1hHBTlvmfkme1CQiAhj3Xt4uK3difeJ8vbnes
	h2rBWHyN4vT3ZHFT04/BpZxYrGwaXRhH0rwfxNFvcth+L+MOaZymp0MtOYYOj0zu+mAhqur42SxW5
	0dMD6iREIht/N4D5DcUSxKMlc//9C9D+uroRs7Eiy0wIOSnOIJwauGNDhXU1qfNXNmLbtjnj/i5TE
	I9edixrhK/8aST2a6wxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA5R-0000000GeqF-3Omm;
	Thu, 17 Dec 2026 11:55:53 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA5O-0000000Gept-48c9
	for ath11k@lists.infradead.org;
	Thu, 17 Dec 2026 11:55:52 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQsdt2913357
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 11:55:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pYrCSJfAkU+4TfxGiO19yR8GX42KZPZkBepV8zYU3nM=; b=mx6PrKN0PZ/3meTl
	ZcoI/VtHZ1mPZjpQI+XAePzrQEk6B+oq54pCnvScGIcxaJ0TrFa3Sl3+GdNqcjQg
	R2hvT48l2PRimIJ2MqD3rIMmT3Nm219lRulG7aznk4pWktAaT7gwTK/0AsbHe6mV
	8XBkAV1rhQj5qgDUD4X42wbyYSb88YxHZgTKzdlNPWoy3nPfMvxhKlElHTy68o5I
	U860OG2773aCLMpymWRbADA4NPVLYcHdaGexOO/dsEpv0oOsnP58GaAxWHBdSwoP
	dYx7LNUVhCVz17vJQk0kJTqiXeVV9JNJDlxTGBfpgB43zD0pkTrf+Qt9F2NhQVTt
	FAVi9w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxm3y2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 11:55:49 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso481760a12.2
        for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 03:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508549; x=1798113349; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pYrCSJfAkU+4TfxGiO19yR8GX42KZPZkBepV8zYU3nM=;
        b=QzneSSs7qQ5fJw8q6I3rx6L5bVOjX/n03ITgnpXNbalX5jvbvho5XHdPpMvUQZ45Kv
         YWbvmai5vEaP+ir94Xf87pgwIILQFXjXgHmhywOwBdqdVLIkC9iDm/uMdvPZ34m3/CPl
         pZgImJ/6emfnamPfWvP4GKGDZgO57TAXSYv2wRckxBXJfoEqVfqRqBxgIQuNxKDvGHdy
         vnwOK3vnKOxLuBeyCBxTiCPRJlH0w5JX6rXMoMspgnE+JlI6oKs7vHZv6TU/JmHc4jqi
         OOrEY73eFIvfEKxHJvmDYw63V+zrpzAA5oMozUUQwJQby2f/2WtnfVlgXkxcJjbMSqQ/
         YPsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508549; x=1798113349;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYrCSJfAkU+4TfxGiO19yR8GX42KZPZkBepV8zYU3nM=;
        b=q0fcre+I/UOmj8El51xiEoFPMz63/H74WsZML15yUn7Zf07JJGB1xH8a936DzCluNI
         JW9IAovqrs4FglumJB7T9subvBBznTihhDMcCNUjSD7Y4ELO7svupHaMHfdNqMxrc8YD
         xS83v7GyXJsYoHZko3tGBLxRgzKRvCT9VV7MWYomWGvkwg4dlNA6yC3FRgDCSR0jdGqw
         soCYv3xDEpzFCDRVQ7VbJ4x6M+4vf2aYShHS9s+Xfl+MzSYvRg4zNIREKn3JlE5TRE7b
         Ik9Hk+pDSEsL/4SoCI0vaydN0EVcpbTZ5W4Vj8tHrNrHB49ak+dR/vSJ9ezwKB0WQxgf
         7AbA==
X-Forwarded-Encrypted: i=1; AL+hErHsxi5wnWThVfsyCI8K1fZ6RhWGe/BV5tt7/gpboqUjw2zaiDNr/JxhZZHt58oOlcJ+yHcIU2Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uFxOR3jZ8vEIodO7qG7+lQ27amW1CovipwwQKbgjpNtp4k2bUrN
	XgCeCv/BT8SCmarNvhmeUWcxxbVyRjr4IiWLoe9uuVUzxvA/U45EshN6eLLwZPI/e2dbh+wZcTB
	qdzZbU5DeXrP8fZAwmelnK8lbWZhF5EKNObqFut//45I/kwr9msTSZ25x+qMo0NN0NSVtegs2
X-Gm-Gg: AZFdTZexAiecjCon3w/+/OuaI+PqEYoRhhaWnIoshtbX3vwkgJHJ6hOIJccQ/QI2ITC
	5XzqBi/UXNfhMvnMHz2mOKR2Polf70eRHiYdNKeXWW0oUR2BVBGk/cSQJkFdCyvn3uLmNkukw9U
	BbZIjGttnWRqfVpwxa6FK3Q/7qjW8EnNjR2X9SAy5VntYMulMMthyBRWnfLM12I1Axkan/26fFp
	/DNdDBSoiKRoz3bgtbsqTG+8NExSjmBlLiOHS6s6kak21vUxZjTIVlF/26G55peyYWE7r/+o7qx
	ECv3w7+1tdEjuPtnjqBM+a85ithsdI9I2sKuDd/GR5z41JE4i4mhQEsH8MjZsGtdSYY84H969ha
	MdF5Rf4d6O61hKohM+OWp1WCjzbix5nKQF5DEdjlS8Zf2tcBVBGBPBCW6sfymefeaHATg01S3M5
	BoOjJ/PUMxmq4ZBCLJPu0i9zgILX0qeA==
X-Received: by 2002:a17:903:3d07:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f548880405mr16650785ad.2.1797508548926;
        Thu, 17 Dec 2026 03:55:48 -0800 (PST)
X-Received: by 2002:a17:903:3d07:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f548880405mr16650565ad.2.1797508548397;
        Thu, 17 Dec 2026 03:55:48 -0800 (PST)
Received: from [192.168.254.30] ([152.57.89.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm80960375ad.31.2026.12.17.03.55.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:55:48 -0800 (PST)
Message-ID: <742eb66f-4b65-43db-874b-e91b267652c2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:25:42 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath11k: fix status_code debug print
To: Andrea Cervesato <andrea.cervesato@linux.dev>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261217-ath11k_debug_status_code-v1-1-1e89b5bf7eef@linux.dev>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261217-ath11k_debug_status_code-v1-1-1e89b5bf7eef@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: D1wWkXSRjs5FZaY1agUUvgwJZPcEriGy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX+65JNso0CAyS
 sBcvDG5tBVizKhulx7Nm7O+qDrZic+sn0ZYSU4p/yPQLn8XXdXrFOvlwSKp9I1QENqm6nhTLZr6
 tiD9TKZS0gv1R67xNgl7yagn/wU42WA=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23cdc5 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=dW81g/TqM68XKTsFK8gIPQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=CGWUTLl9Aby5GjUpTA0A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX2X7I1ei6RH0F
 TxMfEKS0ExhCJ391RkAsEdD/xReZhA7Pd1f6S1KdmsWKCwgzuvmd1hlBH8OyzoAxGScih9KuQA2
 FYoj17Hr8Lhd3hm1az6B2J7A4WGrUS7GvNZNkXnD8K8IhhMUPQGaLQA4HWU3s+7rXnuU4VxKKzX
 dEo7eJJYEV2UKkIn1ImE2i+Q7Z/2lQ1cqAbQbLGdZ0aI1wzn4sLLf5MVkQ8M7BMrpTlB3c72iwX
 5+E54Kc4fYHtEwKy/CvZuYjy3cweOVHHi9FKUdKc8imhBK6k7BWH5ouLSJvv1NX1ooEar4mDtSz
 AUPao7R5afV9HYjKTZB1Q+41B0+jmM94CCkvV5Vxi1+Yo1RKs5zehXGo3ZlcNnxifj0yED+LRTa
 53SsDSUICtsgxDRl+ZBEDRax06hpjOL/YLvElwQA3SA2Qy2dwaQ6LFZBbXh3f19qm0A3cmcMKZe
 lGSc3TMa3p+5/go4pIg==
X-Proofpoint-ORIG-GUID: D1wWkXSRjs5FZaY1agUUvgwJZPcEriGy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_035551_055624_B18DE680 
X-CRM114-Status: GOOD (  17.31  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/2026 4:11 PM, Andrea Cervesato wrote:
> The WMI debug print status code is emitted before reg_info->status_code
> is assigned from the event.  Since reg_info is zero allocated, this always
> logs "status_code REG_SET_CC_STATUS_PASS", hiding the actual reason when
> firmware rejects the country setting.
> 
> Move the debug print status code after the assignment.
> 
> Signed-off-by: Andrea Cervesato <andrea.cervesato@linux.dev>
> ---
> This bug has been found during a debugging session on the following failure:
> 
> 	ath11k_pci 0000:02:00.0: wmi status_code REG_SET_CC_STATUS_PASS
> 	ath11k_pci 0000:02:00.0: Failed to set the requested Country regulatory setting
> 	ath11k_pci 0000:02:00.0: failed to process regulatory info -22
> 
> Since status_code is always zero, REG_SET_CC_STATUS_PASS is shown by
> default all the times.
> ---
>   drivers/net/wireless/ath/ath11k/wmi.c | 14 ++++++--------
>   1 file changed, 6 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
> index 08fd6795ed9e..f4e0531422b9 100644
> --- a/drivers/net/wireless/ath/ath11k/wmi.c
> +++ b/drivers/net/wireless/ath/ath11k/wmi.c
> @@ -5337,13 +5337,12 @@ static int ath11k_pull_reg_chan_list_update_ev(struct ath11k_base *ab,
>   	reg_info->ctry_code = chan_list_event_hdr->country_id;
>   	reg_info->reg_dmn_pair = chan_list_event_hdr->domain_code;
>   
> -	ath11k_dbg(ab, ATH11K_DBG_WMI,
> -		   "status_code %s",
> -		   ath11k_cc_status_to_str(reg_info->status_code));
> -
>   	reg_info->status_code =
>   		ath11k_wmi_cc_setting_code_to_reg(chan_list_event_hdr->status_code);
>   
> +	ath11k_dbg(ab, ATH11K_DBG_WMI, "status_code %s",
> +		   ath11k_cc_status_to_str(reg_info->status_code));
> +
>   	reg_info->is_ext_reg_event = false;
>   
>   	reg_info->min_bw_2ghz = chan_list_event_hdr->min_bw_2ghz;
> @@ -5581,13 +5580,12 @@ static int ath11k_pull_reg_chan_list_ext_update_ev(struct ath11k_base *ab,
>   	reg_info->ctry_code = ev->country_id;
>   	reg_info->reg_dmn_pair = ev->domain_code;
>   
> -	ath11k_dbg(ab, ATH11K_DBG_WMI,
> -		   "status_code %s",
> -		   ath11k_cc_status_to_str(reg_info->status_code));
> -
>   	reg_info->status_code =
>   		ath11k_wmi_cc_setting_code_to_reg(ev->status_code);
>   
> +	ath11k_dbg(ab, ATH11K_DBG_WMI, "status_code %s",
> +		   ath11k_cc_status_to_str(reg_info->status_code));
> +
>   	reg_info->is_ext_reg_event = true;
>   
>   	reg_info->min_bw_2ghz = ev->min_bw_2ghz;
> 
> ---
> base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
> change-id: 20261217-ath11k_debug_status_code-5760d547b11c
> 
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>

