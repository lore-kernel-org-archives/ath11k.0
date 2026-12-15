Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CEB606A321
	for <ath11k@archiver.kernel.org>; Tue, 15 Dec 2026 20:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XxMqJ+Pv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jc4c8719;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WETaYt1X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=; b=XxMqJ+PvqiD3ti
	sMQCSXoDY21SkHFN2aLvXmUb8AAYFmHEQ+t0MBfTz80ihgaLl4h0RmdmWYfXpcIdHXcInB5KoFLkH
	1iiad25A1OtCwMFV93kng4HHzZsv6t0UFt+xsfZhEcIi/AVrlqSAzh3iwwitiFCa3k2nwHwWXeX8l
	elQPlyLgWryQBhSa9nm+vRi6gPEwSNh8l3hWBMvd9yWfVtL39KPFTljGKxX3rYNfi6Kj9J/HEaH7i
	rcKFBOc4LW9SDPvwMS/TZwh24kvybwkAYKd3IVotc3yV4iKbPdzUitwQoQaEXP7NaBmGJypglzubr
	xcsaa70xPKBiLaOo7U4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYpB-0000000BXAd-2MWb;
	Tue, 15 Dec 2026 20:08:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYp5-0000000BX9R-3so9
	for ath11k@lists.infradead.org;
	Tue, 15 Dec 2026 20:08:36 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFJMF9s158540
	for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 20:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=; b=jc4c8719TT2VWVfD
	jGYJW8xsy+H+czKqcdtcFPjFIJyF7/6XwSQ1TNY/nrNvsPDT4sl76+9SZZIKiL3d
	NoOBCDAtHK7rna+CChuxVSotCMW7SwbJp631mGSyUOovNJj2KjxR+gPQs7QDKlwa
	6tkRgZxAIYNVAuhCelCsYo4/rFdGn8nd3Z/kfOtj+i0wHkLHUmnYBzUt8sW4p6BA
	iQfg3VFznHeiJ7YDjzg3F/jq1+eNo5cj0aazNVkszoYhdUcnopw2sYqDbiPG/eF9
	VQJcMMvokytgaDSPpIC/u+q2eSRrIqVNTTl8O1n9ATAtYjmrqind0zon1UyT6CK7
	Oh8eDQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn505cw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 20:08:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so2015813eec.1
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 12:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365311; x=1797970111; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=;
        b=WETaYt1XE+WVT6Bl2XbibQj7bwMk9SSz7xgsYOKn4A6C8+CWKjGvG//yOeVy1/2Ghr
         2LVKzGKuS51kkuJz6x2Kpz1aX/8rdF2Z2J+XjZwpTcS3IIDL82YjTqUXyVspKUWFSxLw
         plkbX4fIDAPox6dGqrz0wmJgAxkmXIXskYueUz5SrPPlf9eU7dkhIfoWC3El/JTwDL7K
         60/2Ct5PirRJY17Lv9dcBAt7Zrj77rZydN+YGIcqDKkgP9wwF4hcA621YB9u/7VngtNr
         Ryu+QxPtnpT9sjV+W/vL/b8AitQD18BkJYPlXE7JqXmmQH/1mOHuFXIbWlwSmJjziRGr
         YJDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365311; x=1797970111;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=;
        b=k21NSQAujCxNXEw4YC7VfiBB2pg+CgCfAoYln12/xUYWdTspc12PzAPLuJBAxLDv3a
         gziPepa3ReUpgzadizqnw8GI3wZvPWkWZ3KfSsFVI6E4so/HzCW5lauen9sI7OvhKmGH
         CwYQIZ1KSbo9eOKXM7AjNrIO5U135AU2q7GIGcKESHTP3gdBXAshdeuw4HoCPdncM4mO
         9zsEDUMcoPQSxqBeSa7v7zQ1MPS2NBaJJ7rr43eCO8DpFmARmyh+ZI71rDThSjSNOn6g
         bsCIfeMmKGXmEwI91b4bf+7o6CFHwDep7jAPGU2E9qL7MYTTLU4pmzvA02Y+RX+76zpS
         YpZQ==
X-Gm-Message-State: AB4q+uFmI/9A0QW/GVGn8x1OtRd5z/i9BK7lq9fACxd23T9m/4yUE4YG
	m381NtoqOMhLbaPAV/j3r2njdvzJVOJMXY7CS+/VAqG1CFXZQkGdFpEGhWKLU5KOZuAvJz0PG9/
	xf94GgrQu9yo7Yhd75bDD9A5s26WFyDcJ9OiCxUE4LwvmtHCchYSouXp9DKLVXa5OXFEu+rtd
X-Gm-Gg: AZFdTZc/YAiDxmOMVKkNOFHYq1qPD13XqP05FwoI4wq3NBTbN7aFHx+nIvwJHJVxrgU
	ysSr2nuZXvZ7JNGukSmZ1QyQMPp5e2fwQxT9PPMR6AtwfQ5Fdl3qrlYPxRW2SqjdYt2fJC7h2EN
	MZBo7MZ1KDa62IG1EmkQLHyap4msEwjyrhmqFEJOqrgbqJx2DVU3VCB9N3zsz2My3pw+MuUN1YJ
	kOglIYVwb8ScmYXieuqzTXblD27BcVfWKatjr1LlmSO52leaijklo6SLLOyzE/7EM1Cd4sYz/65
	jMh3pPvsHVf3bN2lYrqcU65VciCUtSymawR0bYh2eZss78ODTMXASDnBFKB1adjsShgc4Lhv0M8
	gu84QlQvtousSl+KdJ6YVMSJ7TZ8Zf4YY51ikeu/PaSZzLXkk4r2VqPECtqMU93nAHtLue4u7UW
	+qWRp1kHCPwBFALLMDl4t9GENCm99+rC83QHrTQu4=
X-Received: by 2002:a05:7300:7488:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a5437ae9bmr550134eec.30.1797365310754;
        Tue, 15 Dec 2026 12:08:30 -0800 (PST)
X-Received: by 2002:a05:7300:7488:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a5437ae9bmr550087eec.30.1797365310093;
        Tue, 15 Dec 2026 12:08:30 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm7015205eec.1.2026.12.15.12.08.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:08:29 -0800 (PST)
Message-ID: <87becb6f-8fed-45e4-b3a9-80dc6a249b52@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:08:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] wifi: ath11k: check parse->ev before dereferencing in
 fw stats parser
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
 <20261208155523.34570-2-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261208155523.34570-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Eef-p_dcilXYsEPTeT29uZ2wHh1gP3Fd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX4BcEuevNMJ5D
 XADI2ABDLNp+fdw/T3u8oykuIQa2Ld5yvA4wOmQsN1hbVJbd9fERzC7rgCV3TfBk5cYxJJe6tq7
 2o7vtHXonOPpBDKtnpv7CLDuNUJIqx8=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b219e3f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=JlzvZ_q4JRY2hBijbvEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX7JE76N1WUC99
 w5YBQZidg2hJTeOO5cexeVfLiETSw4PFy7eLJfA5cj64ldjW5HP4mDTT/NASJ0bHI/RVOSr0KZi
 7Aw2C6jqtrOv6g2YOJYXDWDSFnBe3bBmwdohZQY2LZI35GzGLlrpLPZzEN8QjzspOUowd5FrMPw
 t+/7uSQMvPfY6Nu633F3YaHV8FxawlKNLRz9sYT7mG+aL81W8ZM7fRtBV1zGf7VMfLHYiJ2JcwL
 o8ncgymY/VIpKPEXPpLfL6JwBdWGAP/ZeOn9NCRDrX/qCt0HDOTuAZ6chDheyNeEs9lU6soD5vD
 cn0WlA7FybMB6WZnd138LM3k8tuv+8MBs75hl5VJ1NW2YZ2ekDfoWAS6mJqaWQkwGRwg6tuEQF8
 xpwO2a7rNGWRJyp/4CNvEmXswDN9jBIAZPOnGGZeP9EhB0+8av/gezm/Op00GJzEcL60Llq/fAe
 GT/V7Ov+SZBMaoOqpGA==
X-Proofpoint-ORIG-GUID: Eef-p_dcilXYsEPTeT29uZ2wHh1gP3Fd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_120832_000595_17613DE3 
X-CRM114-Status: GOOD (  13.12  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/2026 7:55 AM, Juntao Hu wrote:
> ath11k_wmi_tlv_fw_stats_parse() processes WMI_UPDATE_STATS_EVENTID TLVs
> in arrival order and only assigns parse->ev when WMI_TAG_STATS_EVENT is
> encountered. Unlike ath11k_wmi_tlv_fw_stats_data_parse(), the
> WMI_TAG_PER_CHAIN_RSSI_STATS handler unconditionally dereferences
> parse->ev->stats_id without checking parse->ev for NULL. If firmware
> sends WMI_TAG_PER_CHAIN_RSSI_STATS before (or without)
> WMI_TAG_STATS_EVENT, the driver hits a NULL pointer dereference in
> softirq context.
> 
> In addition, WMI_TAG_RSSI_STATS has no minimum length policy in
> wmi_tlv_policies[], so ath11k_wmi_tlv_rssi_chain_parse() should also
> verify ev and len >= sizeof(*stats_rssi).
> 
> Return -EPROTO when parse->ev is NULL or when WMI_TAG_RSSI_STATS is
> truncated.
> 
> Fixes: b488c766442f ("ath11k: report rssi of each chain to mac80211 for QCA6390/WCN6855")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff


