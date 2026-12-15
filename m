Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F6D606A322
	for <ath11k@archiver.kernel.org>; Tue, 15 Dec 2026 20:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DlVC4pFT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKW82eDd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bpsCuONy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=; b=DlVC4pFTRP1P69
	/qiL2XYJN7W3g5VeLP58FTZtwjcDVUQvyQmfDcBL8c1Q5LPPMRFvhUbmx+8IKJHpdW3hEVjWMWkJQ
	t7fhT8FQu9zDLVb1lKUBgO5SoRPo8ds7JiT3qkXyW0x0JzlziVCtgzTQ7Q3XZaTymkixbu6F+Qdd8
	TdTAyP3kO2A7WKwL93owxpssk17KAWsqAz0Xioh96RAh8RFG3+QHBT4ATs2Cy2l1Kwv0QpOoqQtMe
	+FJkFME1Ik/ExOZjbZVVHMSLPTYVrDUhmRHOS4G7LNnwMVMAq7/vWSTwdJB9riu1Z/6TC9ZGWnmWG
	NTvIB1na+a16wiSEvFFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYpi-0000000BXI9-2skj;
	Tue, 15 Dec 2026 20:09:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYpg-0000000BXH2-1E2s
	for ath11k@lists.infradead.org;
	Tue, 15 Dec 2026 20:09:09 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKWr1406962
	for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 20:09:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=; b=PKW82eDd8oC+rgkC
	l3YV8GcK67b728z5KOKUjDRu9A3eS9//3LV5cZPabXDsoYSYqlXMD297KCHlMP/V
	FG/vfZ924tn/3n0XipN60420vtBH63EpZVDbRV5FlxzMv9nVS4gGmDRaI+MoWUoH
	oCyn+DUtsIexQizLRxl6l9usa3nsVBnJk/pZKv5dvzBAKLvqak5vA7rPLTUEsAkW
	tq30B924eXFHnm2y8gRi6m1c/6fJltWChNux2qKa5grtdoE/wHEFy7emWUDS/dc3
	mFkgihAko0nu0lPaAP1V4alMrxxG92E9R+rKNykI3WTtd2ux5vzeUlgdV/hq8zke
	uPqbcQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bqh9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 20:09:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso1696457eec.0
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 12:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365347; x=1797970147; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=;
        b=bpsCuONy5RBN9xFKZqukNIvDPlBbwlzGw6otDxxCicQKUlKAd0k9Kt/1QCCtJE03g8
         PJK+7Io8T0Z8gU9YB3FniMBEqoRU0OuLBC9re6VVM0/3qjEbnw/8r+3LtvC+qz1O4pTE
         ajnAsRk9sRX+DrktTVH0BLRy0Ia2cPAWkZ7jjaXsArn3k+GCvYETImTTH9fNEPM50ANK
         /WlM6owykQKRs6sLWPoYvIlJu7xOgWpvn7gtzYd4dFih+fImjrZ9tgHZ9K9GKwbOi0Nr
         zUUS3U+zkVFTPVM0LaoeshOmKHfdvxw+OoIN2ziylTorM7bPaam5F1H2R+wxiBqPte9h
         ufXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365347; x=1797970147;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=;
        b=p0/vi1SStO/Jz/OmhlYqKa3JTnLwQCE0F+9UbVG8jvxsriDBJcJPQcjFxWzPU4N4+t
         jsoDLvxRUHmT5GihJpBeqc3+1sqrU+eZKxXvobpdg7nnTt3HxH8aZyQQB2eP74KuLPHu
         /vik9ZnyhIB5xR7VGxoxkq2ve9cQtk681aZgE8TANNEUQ5vFHflSZi5mmwbHEL8BtrzN
         mzn9nZteKqjdL7/K8E2pBag+NPP9pzIousWviw2TqP6yzIz5keUu+b56zOFBXN+g0hiI
         ROhNB/CO8plfdU0lkxd+Z1yqN+1rQctcSeMbqBtarWBGDyBOK4UvluYSH9QOqwob/KDY
         0zUw==
X-Gm-Message-State: AB4q+uGUT1BTJICL1zEIKtFLV2ZHP9BTDnn/FIq1UQFxXvJNhEXIuceL
	GZAQeEcHLdNI3VOd5REo9LokwS9pqY228Yht7V653VXXFzv7AKy3RrHDOl971gvx8xQNlgmS6Cf
	6HgkZjhdoHtUchP9Xf5p4tWksUwJzaJ+WgslvpZS++8c8p3nPlB6qIn5Q9+zIPwv1uWN/fDjK
X-Gm-Gg: AZFdTZcfirxtO/CpiYdY9mM47hbxr4ksTPidjz1IMD4RizuwTOlIEkthkIQKwVUaHRp
	7pW0L1beSy+hsLaF2Gr4mAU1JMGwCInRa4YhjbZtbPVg9WWr3JqYP0shJ3huKYPgRbXCZUblKFf
	zPYgjO+XB6b++1XewV5dmOCNLaPF7aQXMWGScfSHjfo7j14nV6UufhkjFgpgLwqyc0rrnE8fw2E
	EvPKenPaPbL8kRBmZc5UuMl1WtZHre1V/zuJ826CkMu2XpQglGHtXOvcWZsXggie22jKgQDnlvu
	Vk63Yqnq1ouUSwPVdvtkzkZihbVjneq9PInBdmR5NNPrwio6PwuGSf3ZV0qIYoPoRH4WEFhb3kl
	ATIVxqgZzgzvYdLoQz8Lgdkgxni1Ow6rEP1I15NpTjCWXQyy5zfYldlkuaj0HrWzZuh70NwhZO8
	sRoRfjI8JgawpNz4kBGBRkVVm6sVXhntupNXCLbF8=
X-Received: by 2002:a05:7023:a47:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b85baca1damr585820c88.3.1797365346938;
        Tue, 15 Dec 2026 12:09:06 -0800 (PST)
X-Received: by 2002:a05:7023:a47:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b85baca1damr585764c88.3.1797365346010;
        Tue, 15 Dec 2026 12:09:06 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm5800124c88.9.2026.12.15.12.09.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:09:05 -0800 (PST)
Message-ID: <8f0bf97d-0f16-417d-8cca-0241c4fb608d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:09:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] wifi: ath11k: validate regulatory rule counts and
 buffer length in v1 event
Content-Language: en-US
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
 <20261209192758.65749-2-hujt25@mail2.sysu.edu.cn>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261209192758.65749-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX74+/OvhlhATX
 57hGrX6lHp/nyl4mdrfDSouQZlZ6Z2SdqPfwvr2S3gat4MbTk6eqqzLsKBuMqtLE4H8uFsyCy/g
 UsaJ6HIvn54ZbpNcWdSAQmEE4QX98e4FvEabUeC04DwQ20mNZgDG8c6DdGEXFmF6Y/DkQ01fC9B
 uiCmIAojxrIRSdpHkDHhU/lsK7nDkiAVjhvdTDqNUq6JwQw2uL63eX+0li9BkPNLWom4q/sACpj
 H5JKLqKdLTwNXHPjhDyQAFSy+ERQfeXEuA5DwMrSL042/gG0kJroBv48mWWLCA+/dDF7M8jID5o
 xi4eH98T0hhXxOZxCDRw8Jv0WzsJWlxz4wPBCDuaiVHLIrGYMHHcheI9AxSoJWq88pbTj7gjuwN
 88F9CWprsN+1nKCxw3BhaqU6z/AsQ15KyIZQ4Lz74TwHmELrLPCSjqwDGksO2dICi+TR+mypL2D
 Ud4cqQVvQAtsPQFmDPQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b219e63 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=4TAGs_jsc5eInsCEe14A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX/3SkI7Jj6q1g
 duWe06mHsZVDDHsrpOh2Qzs/RmPr7kCQug2hnPGoMOjGfp2aZFJA5duSzsa6rYZbnd/7ofzoF1J
 TLLYksFNF7OCB3b7VVoY3QJ3VODY6IU=
X-Proofpoint-ORIG-GUID: da02vhng4Raoz1VCzKzE_TniopKxRRhs
X-Proofpoint-GUID: da02vhng4Raoz1VCzKzE_TniopKxRRhs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_120908_354080_2183CA42 
X-CRM114-Status: GOOD (  12.57  )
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

On 12/9/2026 11:27 AM, Juntao Hu wrote:
> ath11k_pull_reg_chan_list_update_ev() reads num_2ghz_reg_rules and
> num_5ghz_reg_rules from the firmware WMI_REG_CHAN_LIST_CC_EVENTID header
> and passes them directly to create_reg_rules_from_wmi() without validating
> against MAX_REG_RULES (unlike ath11k_pull_reg_chan_list_ext_update_ev())
> or verifying that the trailing regulatory rule array fits inside the
> received skb.
> 
> If firmware supplies rule counts larger than MAX_REG_RULES or larger than
> the remaining skb payload, create_reg_rules_from_wmi() reads past the end
> of the WMI event buffer in softirq context, triggering a KASAN
> slab-use-after-free / out-of-bounds read. Additionally, adding two
> unchecked u32 counts before validation can overflow 32-bit arithmetic.
> 
> Validate num_2ghz_reg_rules and num_5ghz_reg_rules against MAX_REG_RULES
> before summing them, and verify that the skb contains enough trailing
> bytes for the header, array TLV header, and all declared regulatory rules.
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


