Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D8E606A31D
	for <ath11k@archiver.kernel.org>; Tue, 15 Dec 2026 20:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2uC8RWyp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8PFm/5C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cVz9JJLZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=; b=2uC8RWyptjLYLb
	50F5Ow0YmfIMkI5nZMTy+9K/aCrjKB/b6VgCOnYX0eRDg80n4rgexRbM1evjYxxTPoX1Bj0AdDa2U
	8upv8qqOt9qISivDU/MsW6xhHJa4HSP+vS4yWamx2NZM+M74UhZfdwPz0iddx5viDlFicMlDNdwRe
	dSE/wQH394AdyySXT6Q2UfgA6Ii0EG4lMlcaQ3ikr/hI3gVWPicV6Froc8bt+55R6M9DCcnA94xAa
	bHpLTCFsqivP3HHC92X8134z1p6+G8HXgun2tdENwqZIcRg9MlZQknfmEyKJR1ILMGv/BPDqRSpzV
	iNnBxZbBVKKxUYTD9jkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYoh-0000000BX3h-400g;
	Tue, 15 Dec 2026 20:08:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYof-0000000BX3M-1umm
	for ath11k@lists.infradead.org;
	Tue, 15 Dec 2026 20:08:06 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwboF1006545
	for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 20:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=; b=j8PFm/5C1icS1T/l
	LHSEoY9k4zc6tj+jtDQB0JE1JIBpj3La2/aq01pF0dR2GNIUKb+ECcTfCVtEQrzR
	qyj9KHlk7jryXBaHlTGBlZBXvwpR1rIzZmn676pqQrrWa8b9jDKh+sV9fBCTsAt4
	tRYQ3Nh/ibERWnYMj6dk0aKZo8zVozm+NdCx3SXemSQ49Sd2WjxQghf9H2IfDOfN
	UX6NDlT+fApqfeE9tDWZR0E8ZGk9CFvCfbFtg+zi1/I4nEemqpk4WtEL5Pz3spB2
	LxdLYYScxsvOG/l1o3rQbzfsdNy+qlyt+iqWx8KQGgQTn+HtLea/AnsnMFNdA7WB
	UtVTEw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgu91f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 20:08:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a489564e1so768504eec.0
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 12:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365283; x=1797970083; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=;
        b=cVz9JJLZfDDUIqZDw7nS+pUJ1nr+NOnTJ/00JSv8GI9U9uL37RtzO0zzKxlpA2pDMZ
         4mURNuOIkzmdL94ybG9DbicQVIiL8XNGRDwS/vKCUdYkoIhTUeEaBuU26iy2mVgbOp+u
         6YbzKK833TzuGOew7HxlCEW+BYKK8VEx5LiH+ThZpOhou7+08c68MwaWFRybQdDDit9j
         M1JP3Ev1l7Hc002nntOQmWRSc155Kusfr1bfZsNXJduHJ+/S2vV5lCQMIDZqQCOr5L+D
         t1YF3n0mBve7prWivTpU4ySm0vz+12/G83ndPOP5gwjUGuqsQaMotCM9LR1+I99zVlzO
         iu2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365283; x=1797970083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=;
        b=N+uRG6ZPsAqTcnoaeshPrpFs/rSMhFqOwmkZDWmJW2UlJL6wmdJVeq1wSmy9MLyjaA
         mTnQZLHjlvV+0fw6zuF7hj6ueN7kYrI9evFxWpy3X/farFNkzWDtTwSDeKz3o2k9NyCM
         TR8Xcy0QttCQt0DwULsV6DcSIn98pSJc5hu25biJMd7opzhPlOdoy6K4LMxfgc2ORtYK
         DG3CUCkA6gLWA4ahcJZvjxLJKRjymhqV7ih3jyMcdkJrCqhFMYMDRoGQhMtHVRCYSCbH
         LIMSjylyKvIy/057JAYitVBqVkin/ENv/o06501rFJ+VoPtHEvc88x2SY5Aw0S/A47J4
         vOqA==
X-Gm-Message-State: AB4q+uETFloJ+NZEgeuexgNW7wVnjO/UXuDVgKtpUaZAlHZbxJZ96v0R
	WOtugD4cx8lDqWh+oidpYbJlZcRvNbQ6v4eTmP6SuU0Sb0l4tBrWayTQZBr6RF6LTTuL7jeMSzT
	5lVsFicTeGEyou6Ipssk36Ymzg4NTyUYlsuS7ca24+rKGrZZtlsG8zgyX5mLnNIgC
X-Gm-Gg: AZFdTZfdC9FUWWfnQTVGIBENVaryhOc7369sLUPaTKPFt312s//+mHd/ZhFZCLr5K5U
	lZSWVn2gbMfYSzdQ0Ovs9LtGB+UVsVDHxo7IHUJ4m0+fgInvIp+Kisf8JPKu1ZeIl1dd0X4fqIn
	dWGooRujpz4vbe7ZErgxzMGJJOQtJkfG1q3ktaVpvdc+IFeZ1bzykLwWIobNg+OuKytlqLD0OaO
	vN2rucJ3lBcm8dRQd0PTs+yvx0klWThEOngcEOCRmJNq79cdjPYDWwkdcrUcSFXKuypmdKS5Zg0
	BWLAYrmxtVLa3a4dvcyABWGIXJBQe0sg209PWzIbmwG9EAluDBmdDr6c7kCMB31t3qPXvYHqVv/
	U6MmBfRJMWzx9Zso1QNKFU2beJHfVEXLIcbrCNLAgmhwljYWLM/Oecsi54eYPo92lMHjbsFQ87l
	3PMPEHm7sGI3g7vNPeL7zH5ykysfPeBNHsehKXFOA=
X-Received: by 2002:a05:693c:3942:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38a5445d570mr529901eec.26.1797365282932;
        Tue, 15 Dec 2026 12:08:02 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38a5445d570mr529853eec.26.1797365282291;
        Tue, 15 Dec 2026 12:08:02 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm7085508eec.22.2026.12.15.12.08.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:08:01 -0800 (PST)
Message-ID: <bd7bc438-aad2-4ad2-9339-7ec73edf1f46@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:08:00 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] wifi: ath11k: validate hw_mode_id in
 ath11k_wmi_tlv_hw_mode_caps()
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
 <20261208155518.34544-2-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261208155518.34544-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: f8LrHZq56wbHW9gD_8PW-3TBdx-P4t_N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX9v8p76Kb32BA
 AmIncvXxJRcLxyV9dTabw4qcLmN+Lj1ZqCHLVcLBQ2UpAYmRWqR0dsjSoHSph2BrZY/WUQMmizA
 v8Omam51LBgL1nwuSpoCFSkaHbnoDhQ=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b219e24 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=l67plJcAO23U8pZ58dMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX25UN3ZljHl3g
 B7CoTKGL7XWiE7Ghcu+WEz3l3L3mbuiWtPFfgWIYWfW3N8z47RxZJlonYSeoiqXSAadEbqlzPCi
 q92JOrYYMs+/EweYjErYTzd8H4jfIniLeawFASD8OyzhxmGwIvSfKJlY2HALB01uj3Ip+XCM/9T
 E+pB7G/8G7tGv6SfKUmwLLDzSNZxXHmm6EO8Ska+zUGCssLMurhTdpohjRIKZn604eLYZWnsurE
 rs9ht4lsjDBUDqHS+tWD8gvh5YTmFM2mwYdfXXPSh+lxUSp2aUM4dOR7amotXbm2QadS3jBAxe/
 oYY1CkUqbGMKem6yPBXVurrx2Zh54KShts5yUBnsg6qBj4YaymdPqUkQNhtV+asvHC/ofr58hTH
 QBiNctzYRT2S0nfLkY9vyYYupMO5127vREXBq1kdQWh3Bvqm0NNYPxPp5jryWmNB0l7MxvYiNXa
 KOlm5SO0iqdWEiWt1ZQ==
X-Proofpoint-ORIG-GUID: f8LrHZq56wbHW9gD_8PW-3TBdx-P4t_N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_120805_647789_61C932B1 
X-CRM114-Status: GOOD (  12.04  )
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
> In ath11k_wmi_tlv_hw_mode_caps(), the firmware-supplied u32 hw_mode_id
> from WMI_TAG_HW_MODE_CAPABILITIES is used directly to index the static
> ath11k_hw_mode_pri_map[] array (which has WMI_HOST_HW_MODE_MAX + 1
> entries) without bounds validation. A malformed or malicious
> WMI_SERVICE_READY_EXT_EVENTID event with hw_mode_id >=
> WMI_HOST_HW_MODE_MAX triggers an out-of-bounds read in softirq context
> and can panic the kernel. In addition, WMI_TAG_HW_MODE_CAPABILITIES has
> no minimum length policy, so a truncated TLV can cause an out-of-bounds
> read via container_of().
> 
> Validate the TLV payload length in ath11k_wmi_tlv_hw_mode_caps_parse()
> and skip entries with hw_mode_id >= WMI_HOST_HW_MODE_MAX in
> ath11k_wmi_tlv_hw_mode_caps() so unsupported future hardware modes do
> not break valid ones while out-of-bounds indexing is prevented.
> 
> Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff


