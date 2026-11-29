Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B34D606A31C
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 21:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wYM18CaO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mAtc4JW8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=; b=wYM18CaOEzsPwF
	eWffRKRftNapoVWdHr+P4PRN6jCLleLnwDM7gWCza8AtdyKeWhXnx06uP5S9yaKfYIkoeeK7hW+2m
	TbHvvqzRmW+FgpEGEpZjk3P1G8KfhVtByvGtC0PrRTLQ84/9vxBdSdzTLHG4WRED/6n+fPf0Vrffm
	S0iBuL8fk27We0qNyjQuN9AXfEWVkNOi/OAEch3sPquChnzu4u0xZJzhfQYp3WS1oVoHc7HpyhSP0
	ZQCBjEVjvhrlCmv3YxvRYgqfnPS4EFM6pX2sOjhDDi31OfDKjsCPzmpmz4q5kU7c7CAXFYT5GSVBk
	mg1FRT+nzQHoQEJMwxiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmHK-00000002UYq-15TO;
	Sun, 29 Nov 2026 21:17:46 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmHF-00000002UYS-3bsA
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 21:17:44 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1564850366b.2
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 13:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987060; x=1796591860; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=mAtc4JW8ctYHJk8Jq6odI6K745/9TTuoCxdRKzRmCK+r/v6WbCL85ZNoSk1mG9h95Y
         X9D/X7ZVfyxbn2IeODIrrDqoPKohWrvfNl/WozXtOzQuTXXy8VO6I36L3bMC9s0EYu/f
         c68l3uO/Sopbg6v5EDAwjceea4uGeiYUHciQ61J+Mo+/khB3ZjCZBMWZHiC9LON4513I
         aIxXU2/3XrAx7bg1n3s20TsrvZvwP8+v1f2Xie8ncHhfoM3GQB4Fie+mMY+AKKaQbidF
         bzqu3e2kCvMFFzIGT+bEZey0hUMdM/wS+vqE5YJ49LjAvU1w6BOQx8JqXANkZurVcNkc
         vI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987060; x=1796591860;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=X1Y1jgocO9Vf8doCRgkb0rsA3Hvy9cvdbXH2U45ZN6rafD9FijN42MbkrlAgKaPY59
         PxyONvn+4ozVhSTW8r192jx/1zR8g9j2Bh/3ktTXK/spedVZKp1CbNue3hzyACiZh3qZ
         /e/yc3pbmUY/QvaLoaRmFa8OWlfrKEp/xzhfCz19zZjaXq+Q5qGlZeij0FrbeEZKm/Aw
         rN1kG21TjWtwhN2NylSN2U0ItTX3Ek7enkvpdJnx0mJQLDFepT2KrIEjyUVwfnM4vvic
         birPbtdtTATV271Y0ETskAc2kaHVHzcHgRifWtYy5yAYLllktH/SLU4XFeSKbh3zq5IW
         uC6A==
X-Forwarded-Encrypted: i=1; AL+hErGFc7P/T4aZTKiP6SARv0cMwKFr9xbsa1rR6lhXw/Uv9l0sNjfn+Kk24tirc/rLbxuMK0ITQGA=@lists.infradead.org
X-Gm-Message-State: APuU4Z9ly3lAzzG3zuD1K6yGN3Dkj/hM4jaXh53BLqKFVL69KqhZLkT/
	EsxNmDtjMfncSqmheDagXuepSPLX8QGo6jqK5roBUC//wLBjdHhnQVN3tPreTpM8VA==
X-Gm-Gg: AZFdTZcYIgJE25M5RQMYrUKhJGDI3aZhLBeayCYSIddizBImUOKilkVwcZcLsP/mSqE
	WdSmkpcELdbbl+GonJ7Rq+tfpQJXNG1yoJK122tOfF0Owtz9QJI+gllMvBcmC3dEX7U35JfyDEP
	ANaAl+1uRRvs/uErXUMeKsIzmzZofYEatRBNrCNSvRAAqDIf7IaiAdkJ4I5wF8NzmQCovRsD9o9
	NUIPpbG0tsTgBuAF7oxB3sgAI8qUPP2CNKv0L1MWpVFpe0AnIRR3xEU4yAIQB1jz4AEJjXV5dhC
	M5zSKcdaZP9Ho85MZ+YqOXZ1c08eJViwgVZQ69vP6iBR11JaUPZELcn5tdQnlads4waV5E5e1QR
	uXUZ29F2x21XSZ0SYf4cRonEjjfkiptdNKLP/JBhy/RSlQ1J26/lbcuzbDGSP2DH1AveAocI01y
	Ik8BeZcTP3cZQ/HPKtrEe3lZ83jgUuTNp6+3xsk+KVjjQDDh3RHbemQ/CmV2/aH0xxcFJ/p+35d
	GVBWLLBzv62LDpsYO1ANsNDm9HoGMFBMo/W4lhuAPoO47+GdTnKRMpq9nmu1uAJErsu9mVbAlPq
	aoD0jRBKc/zsswbfJ1PyML3msQYj1XjcYxz2GDR2UXKHWOn3X04A8UpEWOxT2A7GAu7pj5vyf9t
	ATTJLd9tMtIHYFHZY0VS/fYqNeEKotKDeBrGKVQ2+w9r5sMAsOn2XOUQoK/3SfqWGKn5J86/j7s
	KQTwPZ1Tut5fTxf/dJ8xnlbC7JpMKyO3HQIKMBikqdCeRDl3mR4yQcuc7MqQG6LU1DUdvzH6G8i
	bxxysT+aQkqXnmkIX/LUx8ujZKw673tDYuSsJ/kDKz2TjRDgqq4rZOzAvwYMDa8e4g0djthHDoB
	XCA9K1VDCCTE
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2571198466b.34.1795987059515;
        Sun, 29 Nov 2026 13:17:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1070869266b.81.2026.11.29.13.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:17:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Sun, 29 Nov 2026 22:17:37 +0100
Message-ID: <20261129211737.3072047-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_131742_252316_B0F31032 
X-CRM114-Status: GOOD (  10.59  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius

