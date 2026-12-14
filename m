Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B661606A31D
	for <ath11k@archiver.kernel.org>; Mon, 14 Dec 2026 17:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ULi2WPDW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMlNawwe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJfrY9S/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9HhTUpP588yg7bvyfTdCMxTvMv6C/LXGP/E+SoSl//U=; b=ULi2WPDWfmjBzE
	QvO+HPzb5nI85drhbKtRprvGzvWSmFXm4p8qcZd0sF8lru2tFjsejdSbIaoeA6o2I4nIwhjesKUkn
	5onPDXfleXqAFMQ+Ttr+rEcnGeEsuDW518WmgnYkkJb/0+ZjIdTqB45IaG0OcrIqASUgLX32oYZ3e
	F6OPAwj0akVkodu+u8+8kxyfP2iYlNTtpyyW7pewFEnUyELoYV0L0WAKGQwMdpEtUZgoQ3NAd8o9X
	zhZdIUov9LM0WXsoNou5umbON8wf8pPM4Am7ok5Fx7my1jE6lkteHLihdh/QMqbXj4fqWYJq+eGR4
	HgUDgmEmeK+psbWSgAnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9am-00000008LVq-3cFR;
	Mon, 14 Dec 2026 17:12:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9ah-00000008LTn-0U5r
	for ath11k@lists.infradead.org;
	Mon, 14 Dec 2026 17:12:03 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB02s1464926
	for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 17:11:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9HhTUpP588yg7bvyfTdCMxTvMv6C/LXGP/E+SoSl//U=; b=iMlNawwebaNqEAYZ
	zwwkL56jGeLTiTNvlqy+2c+nZ0Gri6NyycGHUHtvQMTa+z7wWBcmHNZsYXRY61EB
	pbfvywyE9oGdsTzRCrD8HUrdIp8GpQh27g1qj94xObhk8xzZqUubDHqyXBRNQMym
	cdCRwIuKV+EeosLnR/hpw6lycZq2+MCguzYbj+1GhEXTUwU4ZU8AYDjyqLlddR+C
	iIdPj8/G3lTwdcK22+DLiwbCNYvQBoTT1q4KM4yqngomBmkZTTAb8QwTecFH4Ayq
	wEUBi+VchyKCgEnBixW5UZBior/nJk5TVYhutWFIoZnLs1ySOYmE0X/JaKR1ijlN
	lO1Vtw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpj26j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 17:11:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2222743a91.2
        for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 09:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797268316; x=1797873116; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9HhTUpP588yg7bvyfTdCMxTvMv6C/LXGP/E+SoSl//U=;
        b=YJfrY9S/g7k1SutukIYCIAxp2lc+RIZqgZ7+CNZT2mUhI1Rz8sM6I6ouqwzEybTWw9
         MLRoq8wxiVumGCFHA/hl8UJzec1mwyHhcaf4K4n6O2a9/QX+pvLC8qZq41ng1VvuK/Kx
         HsE8/eO7xFKHdMYaXygtHawdX6H7zmf7GaPcDJE8adhs69KedkNvihWdowsDPFqLkunC
         WQZds7EfMt28MiRaOEt6ZGjUpt5YSMvV1EYZ3UyJ6C9s7zCS+nJw/X/YG+GZRP/ya6G3
         5BhJfjg8BwgN2AVSBhdm7A+7xdpvKdC+GQVBOf4EsOyRhbnenIJwRRdfG7/JhpjX8m1Z
         32fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268316; x=1797873116;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9HhTUpP588yg7bvyfTdCMxTvMv6C/LXGP/E+SoSl//U=;
        b=SoTSSG67EGsYFBAbVADzGiSW6eaLca42S+EbwJ7GcYhd+AW9nwYb1Fmrhu/o7fE5tK
         MrhVX3vjdzvS9HRTVHcU6pyDPHVUAEcUzWTbuADETUUEuojTeOObn7FaYV78M7nYU6gW
         lMBz6D46ayS6z/2vFefplXnTkwWKjSguNsC3JuK41ToyM2K7Vza5ZVXFfTVy3fusv0OK
         YkAdkdHvfuaMt529wLM0Tir1emNexXE7odp3EH5DA+MWx5BhFcfZZeV0x349gMtGS/mx
         Qad9QmWhuS1nC8K4kvpgipmDLh3nLxs4cOFjSZTN0PozqW5Ll26ImsLhMh8xcTkBccdq
         zH9Q==
X-Forwarded-Encrypted: i=1; AL+hErFDxVCkarHn/CkL/PfaoAUokATh3hcH+cnuR658+zM0xBINyDt2MUs5YMPbef8vREDIzlRHmT4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFpQkloIw+H4aPobJv+TSy6mqGL4C6IUOxs5XZAh+eghSrqUFff
	xjyhTUEX9+2lgaBAS3KDanoRaXR5cyUIYLRyD02LLnASZ2f5DTyjeTqJtizmuv7156idDaK8VVr
	UHhbFXY+psL+R5DsRSOsjrBiWVRfY0JoWSjjKEZ1e/fI2Ax64nQA9NUGRdW8oQ8LM
X-Gm-Gg: AZFdTZdbeiigdVABZ4VGzcJMWZSCofz1rEAYObBh+b1KukL7YWlnA26f1iw0jSCk4Ku
	4Hcd1vU2ES/UA4cJZs2djN1IE2W/RIkZvvAS7hUOce8IR4lW+/LsjX8/AzhK7kVGxYFbyKZooir
	ZgwjN1eCRJ/0qIpdKll4NwZkGE2u1QI5vm47Knq9RpWlvlzcyFZXi3P9nPiudJcxIpvxJMdf/+4
	E6QwIS4ZB0/1/gKDe7AJunsp75mb95vNVDC4VJH1+uKq30FAeF1UTdhouphf5B00n5H3Dc//ZQ5
	zB8GlmgGPIilazhfYOp4qnWjOpCOjAQoqK/HgfvuHN+nwbXbUh3f+4jEWplh6Ooqb7L4RFg8obM
	ysLOjiUkx8rSMfSkU41QYu1IU01pm5lNZ7sXJFSpOQoS5cDYpgIRQOQmjFE3CGlMptjpU5eAwRp
	WzbRuBpGkl/eR5SRHx5J+QU1jSxBA=
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr5892448a91.23.1797268316075;
        Mon, 14 Dec 2026 09:11:56 -0800 (PST)
X-Received: by 2002:a17:90b:1d43:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b8e05c199bmr5892428a91.23.1797268315528;
        Mon, 14 Dec 2026 09:11:55 -0800 (PST)
Received: from [192.168.11.102] ([124.123.81.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b47af6asm969130a91.0.2026.12.14.09.11.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:11:55 -0800 (PST)
Message-ID: <61cde1aa-babb-414e-9bcd-f39ee79b35d7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:41:51 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2 0/3] wifi: ath11k: simplify regdomain handling
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXxEMTStkpn+1U
 zmdHhtpeVNQxnqtxSDJmVEg+YxFt5PvdOV1a9WIg5rmAmBY00/nVe78kmjCd9Ed9aBoCyjkZx2n
 BJnwf5V8biqmDGBp4YDlcvtY2xTkXZbU6gXIGuldmV89Tn67qPpL2u5M/zYfMUitURHt0mEg89y
 I0Ipr6VMQx2S97n/fUdrmZDiv1DKH3/Z6R1ALCFOK0SwaGTjln1YoA+vYYH1PEt91L9WXGjppUD
 Bg2OgV4h8EPHsS6eJZBqmebqglM0U0ezlq6wYYhdzYQXNAsiQyTrcbrHI8NUYEYmc4wDxw43jlZ
 71BNrZko6OO6q6DY6UDiuTSoSppqlnirXgz33DkwFRt70yF+Io7BTSaFNG10i768k5i0imy7WjM
 zn/Yt19vjs7PhLv+tSqAc1mWyqTAKFoKiafd67NiT4zZOCy52L8MOzUoLPoG70HD5Iu+SJvZswd
 x8AoPkXw8+IDlu63XQA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b20235d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=WcLwt0pvHDAIUQ3iVSLIEw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hYrg-apqk5NEbZrjh8sA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: dmRNRKPcyxZE08uvzRz33Hfr03ri4IZ4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX/XpxJ5cct/iS
 t0C49TLPCNYqwQGdMwwlIAIO86uF3BM7iwmZR18G57GG3rPo0z/NEOX5xf7yZyxzAhT2Zo8kZ6a
 kVSvFFrYL9APVFheJPptR7HBp80sltU=
X-Proofpoint-GUID: dmRNRKPcyxZE08uvzRz33Hfr03ri4IZ4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_091159_284512_2CC6AFA0 
X-CRM114-Status: GOOD (  15.73  )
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

On 12/10/2026 7:38 AM, Baochen Qiang wrote:
> When firmware reports new regulatory rules, ath11k hands the regd to
> cfg80211 asynchronously, and then needs a reg notifier callback and a
> dedicated worker before the matching channel list reaches firmware. This
> was needed because regulatory_set_wiphy_regd_sync() used to require
> RTNL. Since commit 8ccf97e5f67b ("wifi: cfg80211: regulatory: stop using
> RTNL") it only needs the wiphy lock, so ath11k can do the whole update
> synchronously.
> 
> Patches 1 and 2 are preparation with no functional change: they move
> parts of ath11k_regd_update() and ath11k_reg_update_chan_list() into
> helpers, and rename ath11k_regd_update() to ath11k_reg_set_regd().
> 
> Patch 3 applies the regd with regulatory_set_wiphy_regd_sync() and sends
> the channel list from ath11k_reg_set_regd() under the wiphy lock. This
> removes ath11k::channel_update_work, the NL80211_REGDOM_SET_BY_DRIVER
> branch of ath11k_reg_notifier() and WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER.
> 
> ---
> Changes in v2:
> - remove the rtnetlink.h inclusion from ath11k/reg.c instead of ath12k/reg.c
> - Link to v1: https://lore.kernel.org/r/20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com
> 
> ---
> Baochen Qiang (3):
>        wifi: ath11k: factor out choosing and copying the regd to apply
>        wifi: ath11k: factor out filling one channel of the scan channel list
>        wifi: ath11k: apply regd synchronously and send channel list directly
> 
>   drivers/net/wireless/ath/ath11k/core.c |   2 -
>   drivers/net/wireless/ath/ath11k/core.h |   5 +-
>   drivers/net/wireless/ath/ath11k/mac.c  |  19 +--
>   drivers/net/wireless/ath/ath11k/reg.c  | 272 ++++++++++++++-------------------
>   drivers/net/wireless/ath/ath11k/reg.h  |   5 +-
>   drivers/net/wireless/ath/ath11k/wmi.h  |   1 -
>   6 files changed, 120 insertions(+), 184 deletions(-)
> ---
> base-commit: d469021d192736fa1898371a10a24897e30ba361
> change-id: 20261106-ath11k-sync-regd-0fd6f55a2137
> 

Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>


