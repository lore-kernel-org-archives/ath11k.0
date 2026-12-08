Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FB2606A336
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 05:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S0WG4mhK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INlp5JOJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FzFmopFj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ov4LaUOimvhZEljl9vA3xoPMcfP5sqBtXuNmqytrNM4=; b=S0WG4mhKE2ooVF
	63SJhRyx8vZwA/2AwdVWCnKTTsUAVwXu3Bo1CON1Uni0Q6vh6gXkyiWyD/CSdLphKJelMcToTiukt
	KETsiB+sytnYQ21v70xDJDGe82RHw3kJrvm6mYCvTcEGtsKFp5ynh36QBzblvpNyt/MMi5BteD6/1
	kQxENHol+rfKQQMASwsocAv+NfYoUPJOI5Kb8HF+5zPlOl7U+BSxbbsUq4u+fluXF0uVmGvu9wQs8
	x94W2FutfMT/IBopTA2aJxVftwjCyLESyIUQ8gji6Dg1WnKAOGnezcD1aOWcrCHrFGeeBr2AWZqHz
	G6TUBVsvzQD4XBFuabmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanq1-00000008EmJ-1Npw;
	Tue, 08 Dec 2026 05:34:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanpy-00000008Elw-0jdS
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 05:34:03 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDSMn3223284
	for <ath11k@lists.infradead.org>; Tue, 8 Dec 2026 05:34:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ov4LaUOimvhZEljl9vA3xoPMcfP5sqBtXuNmqytrNM4=; b=INlp5JOJPLbePKXU
	yITqz8AT26C45q8hrw9gwV2b5eQSHScRlZxdwyl5UcQ0FrPsKQk8muo8ccVKO63R
	weYz6oF4Tgu9h302NfdYm40z8FyL0y1tV96baW1o5GNhUos3Wbjnjz8mc2hMecaN
	2LbfEl68aFnL9J755pExmyoOsywa/IUJfZEUxnrUR5LYaz/a8VelDmiWF9J2pv7G
	PAYnurDsqek4n9rBB2MZqlnWwANwyuC8JjRUjq/RqV36tF4Sy9baw30P7k9fIw+A
	Gr7S0Uq7oErddzNZWNfVItmgqVEuArkQ5gXuCh+39OjmbT0FyR6W4zblJqGh/O7m
	8NmllQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsmcme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Tue, 08 Dec 2026 05:34:01 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13c91257dso1271775a12.1
        for <ath11k@lists.infradead.org>; Mon, 07 Dec 2026 21:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796708041; x=1797312841; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ov4LaUOimvhZEljl9vA3xoPMcfP5sqBtXuNmqytrNM4=;
        b=FzFmopFj62AiNWoVZMRWZLLbnDK8Xx+6rrqooc8w4W3H//ekGwvklYPrMVuIkRaupg
         2sUE2QFfqxlk96QgE4uMgaYVd9rKihv/n93zbUeE3gcE/oVId8/gVOL57Q6SiS6BRFOG
         t6v2euuOuQZTYmNHQL61BUo3rpIQGSPDo8UjlxtbkwnpnlAeXOwijQDjuyrbSKTLO/h1
         9bxx+Su20zgKG+xhk4+Qx/BeI6EvPsNtgejBKiVmygTaIjprHwSbqvN95NnGrreoLZwP
         PjHsxXWiYh4VPyYcHvqtGrU+KCaHmDsYJgY/1FCPUXpfYCjeDDK9jJy6oXAZYaTEASOA
         LdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708041; x=1797312841;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ov4LaUOimvhZEljl9vA3xoPMcfP5sqBtXuNmqytrNM4=;
        b=M2p+yijZEA/HELL++MSnGJWr9A/N/w9rPx+ggLp2Rn2kDgGdVLpdosTg2ePzarLCbd
         BJ6HJ7yMRULAxHDKMr2t5i2Lfb2bo9eFvR3GZuFUGmUkwQPB2Tco/ax51Z1qlc3G26Cr
         FPvn14v0CTmwygzkbEaQS/UE9s/DK5bkMfeVtAuak251ubMEDCtKt+4kx+jr/iCXES/I
         pd6Dh7DQ+vGUkF5KUYWhArWJCjS9Ya9LUMhk+iJs4U6zmtpK4aHeZYWlTaOu/4NV4XGb
         sXo/UmqpCqJ5cRGUa9zTsSZJD24H0WWCR/tLEGNfGO6lZaiR2fFVZdkybdWVLctQQ/n1
         0oUg==
X-Forwarded-Encrypted: i=1; AL+hErFvPGsAGkxwWgL422BB8VfgYUyfYf7HKM+a8fXBl6cJrzp6urvNJK+i426gfBQHRQKVWojRraE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFFpW/q1MWbeHRFQlsuD6RQr/QQtZFufZViueaE60Rwx2jBcNzh
	xZ9fM++upD/Ylu0dvIUU8aDKww7nhS1PkFEVeh55MS/8SC8UU8st5Np8GNJdSRZIB22+jxHlHse
	Q47CsF5HbPNxhMPWPLcS2gMIS7eQ842ok3tvFGIkUUY4ItYLBf/UEdfnju3bTC/zg
X-Gm-Gg: AZFdTZfaF4frzTRHMg5GK7vB7eMDuFAIyfTqrAifCiz47V8KhmjypU4PhTJFn2xEN0s
	vuQf1AUk6WjbM8snRN4raV3Aom+R57MgsvmVTne/9kib3eO0ODw+uOygZfTP4M7niyIPYBr+yYm
	lkAuK+kCY07b7lgmVm9RnTqIdu672BF9KKBtj2+sh4FzbD7rsbp25TJNi6/Yn3KFmYM7gdrbj09
	y3OhDKKfjyQf94PeSLrA7zD57tIEUUU0QXLV0p1qOGF5AUsDTSiAZIcBRL9gel4Q4D25YUH3NB6
	GLYWbzO4HqlrwvAnlw/4VJAz6r+Cj2W6Ki5smpt14ezSed2OH+mEyF66M8NElP73WN6lU0hDsLm
	tEERaiRvcz1zPyA/fvsrLckdtbi/0IcqliuleO5Z7YNGY+anPAM3wORNc+uuSAx7kMgWLJ0pYgr
	VqiRuYSLVLyrToKCePOhagzaxIKRIu0J2fgYWX/ktKft8=
X-Received: by 2002:a17:90b:5868:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b5e067dc2amr10895523a91.26.1796708040839;
        Mon, 07 Dec 2026 21:34:00 -0800 (PST)
X-Received: by 2002:a17:90b:5868:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b5e067dc2amr10895506a91.26.1796708040325;
        Mon, 07 Dec 2026 21:34:00 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d740sm2271621a91.6.2026.12.07.21.33.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:34:00 -0800 (PST)
Message-ID: <170c1fed-ce44-4e94-be01-7a1900c5837e@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:33:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] wifi: ath11k: use kvmalloc() for the TX completion
 status buffer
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
 <20261102-ath11k-oom-v1-2-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-2-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX7AXMrYpaOPzM
 3vCRAprXeKQX/1VAZDjARC4NjH+27P8WN1fiIJJa/gDJRaQYewsylaZ9SsTUcD3/O0Hpqc1Ph91
 5LwK47vItsT0Aha9P3r6AQfOymqFHdg=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b1796c9 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=xNf9USuDAAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=88O8MnbyuxHnkHClZ4EA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: 7AbN-m3HmDW2O1ELBNoMRE5yvY6fIL9x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfXwxaCU/q9JFTo
 DvN/c9khx2d5jjrlNSzqAojnoEf/8tNbIbUMxJN7rbM5AmmRziU9xxyEB1wofnchEywNn7lSe6B
 LUHiIaixt3jw3yXna7mzsaih/Y9mJAHRnfzccUjaeq4/PzqoCh2T21xF0/YqlD6X7BOtNBhG5sx
 Ulhg8Cs0thkTAR7gglIHROQoyi0s/gwegR4ZN0R6ySIXudSuwT/MZmzCt2VOEgbiIpRsz6EK1+u
 rZMpU6EEirugMx8BG8GGbaopWKw7sHPKCIdFe09Q7iD5MaEL+QsNmFZ2S0XOiATydR/YL77OOKp
 hFR7OZGTjdcjRmkyNvf+6xsYrL/17pgyiGy8NKQolII1LmgjAoxi5dO3KSgaCOJ6WxRWhSH4d/P
 iK7dltanKMlGbqthOQZmTX+8t+CAtpiR3y7zADR1A63PhBZawkU6eI7ZLvM4wtWZQbo71DdOnlX
 gS6gnwPKAVoA/rL5Ekg==
X-Proofpoint-GUID: 7AbN-m3HmDW2O1ELBNoMRE5yvY6fIL9x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_213402_251571_291BECAB 
X-CRM114-Status: GOOD (  25.82  )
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
> On devices where resume from suspend (e.g. s2idle) goes through the
> firmware crash recovery path (ath11k_core_restart() ->
> ath11k_core_reconfigure_on_crash()), the driver reinitializes the data
> path by calling ath11k_dp_alloc().
> 
> ath11k_dp_alloc() allocates a host-side copy of the TX completion ring:
>   size = sizeof(struct hal_wbm_release_ring) * DP_TX_COMP_RING_SIZE;
>   dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
> 
> With 32768 entries of 32 bytes each, this requires a 1 MiB allocation,
> corresponding to an order-8 page request from the buddy allocator.
> 
> During suspend/resume, the PM core restricts the allocation flags by
> clearing __GFP_IO and __GFP_FS from gfp_allowed_mask (via
> pm_restrict_gfp_mask()). Under GFP_NOIO, page reclaim cannot perform
> I/O to write out dirty pages or swap, and direct memory compaction is
> inhibited (gfp_compaction_allowed() returns false without __GFP_IO).
> When memory has become fragmented over time, reclaim fails to assemble
> a 1 MiB contiguous block, and the order-8 allocation fails with -ENOMEM
> even when hundreds of megabytes of total system memory remain free.
> 
> The tx_status buffer is accessed purely by host CPU software (memcpy from
> the hardware WBM release ring descriptors) and is never mapped to DMA or
> device physical addresses. It therefore does not require physically
> contiguous pages.
> 
> Switch the allocation from kmalloc() to kvmalloc() and kvfree() so that
> the allocation can fall back to virtually contiguous memory under
> fragmentation, avoiding the reclaim failure.
> 
> Additionally, fix the error unwind path in ath11k_dp_alloc(): if an
> allocation fails on a multi-ring device or on ring 0, previously allocated
> tx_status buffers and initialized txbuf_idr radix trees were never freed

not exactly: the old fail_cmn_srng_cleanup path left them allocated, but the tx_status
pointers stay in dp->tx_ring[], so the next ath11k_dp_free() frees them. That next call
happens on either path:

  ath11k_dp_free()
  ath11k_core_reconfigure_on_crash()

  ath11k_dp_free()
  ath11k_core_soc_destroy()
  ath11k_core_deinit()

So nothing leaks; the free just happens later.

> because the caller (ath11k_core_qmi_firmware_ready()) does not invoke
> ath11k_dp_free() on failure. Unwind all initialized rings cleanly by
> destroying their IDRs and freeing tx_status.
> 
> Reported-by: Jeroen Trappers <jeroen.trappers@gmail.com>
> Closes: https://bugs.debian.org/1152007
> Fixes: d0998eb84ed3 ("ath11k: optimise ath11k_dp_tx_completion_handler")
> Cc: Jeroen Trappers <jeroen.trappers@gmail.com>
> Cc: 1152007@bugs.debian.org
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunseong Kim <yunseong.kim@est.tech>
> ---
>  drivers/net/wireless/ath/ath11k/dp.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
> index be65d73b904b6..45602ec2dce63 100644
> --- a/drivers/net/wireless/ath/ath11k/dp.c
> +++ b/drivers/net/wireless/ath/ath11k/dp.c
> @@ -1040,7 +1040,7 @@ void ath11k_dp_free(struct ath11k_base *ab)
>  			     ath11k_dp_tx_pending_cleanup, ab);
>  		idr_destroy(&dp->tx_ring[i].txbuf_idr);
>  		spin_unlock_bh(&dp->tx_ring[i].tx_idr_lock);
> -		kfree(dp->tx_ring[i].tx_status);
> +		kvfree(dp->tx_ring[i].tx_status);
>  		dp->tx_ring[i].tx_status = NULL;
>  	}
>  
> @@ -1093,10 +1093,10 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
>  
>  		dp->tx_ring[i].tx_status_head = 0;
>  		dp->tx_ring[i].tx_status_tail = DP_TX_COMP_RING_SIZE - 1;
> -		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
> +		dp->tx_ring[i].tx_status = kvmalloc(size, GFP_KERNEL);
>  		if (!dp->tx_ring[i].tx_status) {
>  			ret = -ENOMEM;
> -			goto fail_cmn_srng_cleanup;
> +			goto fail_tx_status;
>  		}
>  	}
>  
> @@ -1107,7 +1107,14 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
>  
>  	return 0;
>  
> -fail_cmn_srng_cleanup:
> +fail_tx_status:

I would suggest the new label sitting above fail_cmn_srng_cleanup, rather than replacing
it, such that each label handles its own stuff.

Or I would suggest dropping this hunk (into a separate cleanup patch?) since doesn't
relate to the fix?

> +	while (i >= 0) {
> +		idr_destroy(&dp->tx_ring[i].txbuf_idr);
> +		kvfree(dp->tx_ring[i].tx_status);
> +		dp->tx_ring[i].tx_status = NULL;
> +		i--;
> +	}
> +
>  	ath11k_dp_srng_common_cleanup(ab);
>  
>  fail_link_desc_cleanup:
> 


