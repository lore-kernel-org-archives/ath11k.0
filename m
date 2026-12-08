Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682E8606A31D
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 05:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zidFB8NV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT6KizzZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDqqqOWp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=; b=zidFB8NVwk6Oo6
	9g6nZrJOe+XJWiajOe3vSL4UApq7r7MhJDA+oc7haEm8wcGGcQAo4HCthQOTZlJg6TDFge7npbPEI
	bAkhPDh+EetcGrngm9FhHRs9XI5s2yjHJoWM/4+j/YhfOHGfl0l6ErUlqHrpUaN3d/438bEfczQp3
	eIw6XFU0bWgnR28DmectdV6qzWVlefTUHED6KaipdG5xYgOEQGfDOE9vYggZuBmkzrstcrGdgEVpO
	cHcStaRjGMgTiUA6ovBOYNmCoCjYAP406Gw+CVooL1KTrZceC19QAIdrNrhpzstVzdmMpuF1udGSM
	5YXqn3/wRNEiK1UP6+2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanhd-00000008Dt7-0uM3;
	Tue, 08 Dec 2026 05:25:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanhZ-00000008DsT-3O7h
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 05:25:23 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDRdH1685027
	for <ath11k@lists.infradead.org>; Tue, 8 Dec 2026 05:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=; b=lT6KizzZV/q4HPcD
	Skd6zX3ZeoIYitCEWd4YL6/4YL2Rvjl1k1AZRUyFfRE/y/UBtlQZfvjhMkCx0qwO
	2HS7WoxRZF6joev1WVd6qYe+ckSecEmdLcYFAKaVoagVh5clGzXJDCm3uKMOz8Id
	H/NTxkhv90FrdRAWsDo8PLrBYRO8c3b7U1TxMgVHswIRVx+98UM6fbMlLqaVT/+e
	gEgUia3ozkAwPO2DJxvBR4EhNQGvEUd4VGolg7qzdkk4t8kVn5m6/rujXVzvPXtr
	zEo3ZSoQ8/z4bkzyAt22pYl/3r5trfsvB+NUEPcJixFLejYBNeopajbpcGR/3Fw4
	H/9x7Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt4f03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Tue, 08 Dec 2026 05:25:20 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd97f89731so314990a12.1
        for <ath11k@lists.infradead.org>; Mon, 07 Dec 2026 21:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796707519; x=1797312319; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=;
        b=WDqqqOWpM5SmFAev2bNAwueRBk2yE5vO7tnf4XY0xUKaOIZUjnB/Wg0r9uDtQ53mSm
         i0l7JKuZav19e8mle0BYSq9a7cFSQyCaQQFndmMuHYQTN1ZZZmKOZ8fN5Gw9z6AO+mvI
         K8lF+V940lWcVI8v7iVBKvgcTSREHiy/ZuULce/i3wATToo6KR9J/xpu7tPs/TxoRkIF
         8wXTyO1BeaGjzJ97ymZ9JNaXSBedThJjhp9ND6hYbEkWv4kbBtgjM2WFf1hl6oLJuqsF
         5BcNdkPPBD8jzaIYY0237JrOC2RCk4NSiCUrrHHdT5Xmpwp2C9GjOaZK0kQ/PNYwfm5l
         uwcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796707519; x=1797312319;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=;
        b=h5e4Q9ueFnCrQSETVafKGh9RtLSDFugCaIzmjVw+4XNwgPMDp2EB4S1yVM2DW8ldOo
         i7ARrvbVclPFacJymthG0+N7zaW5v4WrUzVRelCKhnY2WFvxhieNos1XgboQyQo0QWqR
         SAYj6naBbgxp2H1wAfv0A0KV+iAcqLgMzzMiwtRSnDfNd5dJIXMFslSAJRToyHj6IFB4
         +e10Wvgkh9AvNAWF/2SREIOCOSv9creCFfPTHkf3ZdLfBO0kZmzpttoWvMvbi1gPRQpP
         GoRITSokFgOpQeauOkqF+R4vS7dwyA4D1tQ0I3PkgP2WP++aGCz0/ttviR/NXaJB4jMx
         TS6w==
X-Forwarded-Encrypted: i=1; AL+hErEfnwndrQgDpEHeagwshC8HVYuU46Pscl1oYjHh3tB58vstw7KOnuzwGc4mwOQmN46WyM2q8XQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFmGKC/rLk7z1BX3g2p2F6L3OL1cpMo42w8esmV7Ll/ehNdVI+M
	8YIgn9JJ2HsqudWsE9H8pDETXfB542SckyoyPrOAWSDL5qh3Bm/lXvvi+zVHHHXtEcWXC+OYtVk
	CmUPCgDWm4ry5Gz4ubx+U5jqVMRLYSvrLuUdft30uPzTz40dAnbXKZGCCz6xTevYH
X-Gm-Gg: AZFdTZdrN2CsCG9HUzwCoTIZqRXcv2KYtwZJcm/TsenZg3DBhoC71+OLwKscKRM1y5m
	Mk8Zda9pugZ7cBNmAjS732wxhLE45qtsiaMVY+zd9zkEjfJq5x9/4/T9k2ODBjNTx+oG1aUAHnN
	ROHJybmEXxrL9MO4jq2LoreH7R8yTQ0m6U3VO6XlnaTK+CzD+8ILjeGI1CnNAtZM1Kydmt5duqr
	sHguBLTTkjZrujYDve+sZo6sJHtVfgH7q8aWvdrVvpdLLrVi53/pYel1XDjXd/Cevafc9bGRPHj
	hFOFodQNayd7CCHxFUv094L/Kbsn+GKZo/s1qnWIifSi6at7mSZEA1VtfMe+8YVwiw5ziVXGbqY
	iG2pHbypmaT5JN7OAX9bidMNoopMPYApUMwn9SAWYH88+x36kArxF0QDjmaCdYtegaRtwYgeAHw
	Ks+OGcaHmjEH+Ixa0BVJDzAFC33F5M92Pg1D/KCudNN3Y=
X-Received: by 2002:a17:90a:c884:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b84bd48e28mr990701a91.17.1796707519141;
        Mon, 07 Dec 2026 21:25:19 -0800 (PST)
X-Received: by 2002:a17:90a:c884:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b84bd48e28mr990683a91.17.1796707518633;
        Mon, 07 Dec 2026 21:25:18 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm2223710a91.12.2026.12.07.21.25.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:25:18 -0800 (PST)
Message-ID: <07cc5096-4639-4986-8b29-de1a4378b2ef@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:25:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] wifi: ath11k: don't free HAL SRNG memory when crash
 recovery fails
To: Yunseong Kim <yunseong.kim@est.tech>, Jeff Johnson <jjohnson@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>,
        Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Shashidhar Lakkavalli <slakkavalli@datto.com>,
        Kalle Valo <kvalo@kernel.org>
Cc: Jeroen Trappers <jeroen.trappers@gmail.com>,
        mike Seo <mikeseohyungjin@gmail.com>, 1152007@bugs.debian.org,
        stable@vger.kernel.org, Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
        John Crispin <john@phrozen.org>,
        Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261102-ath11k-oom-v1-0-f3c391bd63f3@est.tech>
 <20261102-ath11k-oom-v1-1-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-1-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX5qeSBP80NR36
 gTo7oxw4IOl4wDbSthJa+y9eega0XrM3AzGpKa/ARSWUW8ynyb/u5HJgGw35jyi0B1guE/HaCWb
 a9LOkBKPLsw/OUgxjOSOr9TXff+5l4g=
X-Proofpoint-GUID: mkvU0uqZZMxlWCuY_Buw1UUbAa2n8JCW
X-Proofpoint-ORIG-GUID: mkvU0uqZZMxlWCuY_Buw1UUbAa2n8JCW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfXzK7E35eiQgEt
 qJ0J8TPfXKjbe3sflmEeH/49wqzzg7nCBwADb/RpsS9ojyuGbS+8ZWs3pHnijzNh5io379swO4D
 KPqHOCL68cF4ngh3a3M3NDd5krN1sVZDgF1ghKqMrU2NGVmRkYmUqltWudN5QHoqJP1Hmn2scB7
 gDdgMHSD2ru2E43MV6MjZ5cY7fqCerdHQXLL9oXGszIyEErM8wsDau/JgJ/Tu3JN81dRE1/0I0A
 1T/I8daXAyIXlSguNbHzzGzZAgQT+TJkbYkJsXwdSgPEd5kJ5ajHO/jh7pIWlEAi2j7lNgndEpO
 cpi+k/E8RKeNgOv+fCltSGlBP5z85X1XxgX7IsQpAIT+VgEExyOvgvx8m4vAx/JOiyjSJ8h/kHF
 IYqW7WZ4Oa2/e10xxHzX2dCzDmPKLp7abuKAMMzDZa5EfD5RJeo+YLHlc3pjmAjQY0Ab+pTkE6S
 HDR4ZsjiOFfu6/iPA1A==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b1794c0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=xNf9USuDAAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=sGRgD_mMNB22w7k0RnYA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_212521_999335_BEBD5026 
X-CRM114-Status: GOOD (  32.80  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/2/2026 7:59 PM, Yunseong Kim wrote:
> During system suspend/resume (such as s2idle), the device can go through
> the crash recovery path (ath11k_core_restart() ->
> ath11k_core_reconfigure_on_crash()). In this path, ath11k_dp_alloc()
> requests a 1 MiB order-8 allocation for tx_status. Because the PM core
> restricts allocations to GFP_NOIO during suspend/resume (via
> pm_restrict_gfp_mask()), direct reclaim cannot perform I/O and direct
> memory compaction is disabled. If memory is fragmented, reclaim fails to
> form an order-8 contiguous block, and the 1 MiB allocation fails with
> -ENOMEM.
> 
> When firmware crash recovery fails due to this allocation failure (or any
> other failure during ath11k_core_qmi_firmware_ready()),

actually it is not 'firmware crash', so how about just saying 'when
ath11k_core_qmi_firmware_ready() fails ...' ?

> ath11k_core_reconfigure_on_crash() takes the error exit path and calls
> ath11k_hal_srng_deinit().
> 
> This is fatal for two reasons:
> 1. HAL SRNG memory is allocated at driver probe and freed at driver
>    remove. Freeing it during crash recovery leaves CE and DP rings
>    (which were already set up again, e.g. by ath11k_ce_init_pipes())
>    with dangling pointers into unmapped DMA coherent memory (hal->rdp).
> 2. ATH11K_FLAG_CRASH_FLUSH was cleared before the reconfiguration
>    attempt and was not set again on failure. Consequently, when the PM
>    framework subsequently resumes subordinate devices (e.g. wiphy via
>    wiphy_resume() -> drv_start() -> ath11k_mac_op_start()),
>    ath11k_ce_send() does not bail out. It attempts to access the CE3
>    source ring and calls ath11k_hal_srng_access_begin(), which dereferences
>    srng->u.src_ring.tp_addr (pointing to the freed rdp buffer). Under an
>    IOMMU this triggers an unhandled page fault in interrupt context,
>    panicking the kernel.
> 
> Fix this by preserving the HAL SRNG memory across failed crash recovery
> and setting ATH11K_FLAG_CRASH_FLUSH so that all subsequent CE, WMI, and
> DP send operations immediately bail out with -ESHUTDOWN.
> 
> Reported-by: Jeroen Trappers <jeroen.trappers@gmail.com>
> Closes: https://bugs.debian.org/1152007
> Fixes: 32be3ca4cf78 ("wifi: ath11k: HAL SRNG: don't deinitialize and re-initialize again")
> Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
> Cc: Jeroen Trappers <jeroen.trappers@gmail.com>
> Cc: 1152007@bugs.debian.org
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunseong Kim <yunseong.kim@est.tech>
> ---
>  drivers/net/wireless/ath/ath11k/core.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
> index 766ae27306f43..b859b26f31114 100644
> --- a/drivers/net/wireless/ath/ath11k/core.c
> +++ b/drivers/net/wireless/ath/ath11k/core.c
> @@ -2349,16 +2349,24 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
>  	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
>  
>  	ret = ath11k_core_qmi_firmware_ready(ab);
> -	if (ret)
> -		goto err_hal_srng_deinit;
> +	if (ret) {
> +		/* The firmware has been stopped and the data path is gone,

ath driver now follows networking block comment style: the first line only has a '/*', the
actual comment starts from the second line:

	/*
	 * comment starts from here
	 */

> +		 * but mac80211 may still call into the driver (e.g. drv_start
> +		 * from the wiphy resume). Treat the device as crashed so that
> +		 * WMI, CE and DP TX bail out until a later recovery succeeds.
> +		 *
> +		 * Do not free the HAL SRNG memory here: it is allocated at
> +		 * probe and freed at remove, and rings that were already set
> +		 * up again (e.g. by ath11k_ce_init_pipes()) still point into
> +		 * it.

the 'Do not free the HAL SRNG memory' reads odd since there is no HAL SRNG memory
allocation in this function. It makes sense in the patch context but not quite in the
code. Should we remove the second paragraph?

> +		 */
> +		set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
> +		return ret;
> +	}
>  
>  	clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
>  
>  	return 0;
> -
> -err_hal_srng_deinit:
> -	ath11k_hal_srng_deinit(ab);
> -	return ret;
>  }
>  
>  void ath11k_core_halt(struct ath11k *ar)
> 


