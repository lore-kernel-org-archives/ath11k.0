Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F47606A32D
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 11:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aoaCCzjm;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=heyDSt0Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=; b=aoaCCzjmLqfgwS
	Cz0TKsDU5N1MQNj/sqVLjm7Lpv8OpcTShDKzzhXdTMnPrNLvBj05yJeGIrprkHn46HUJT5nv5XQRU
	SdjPnnFDPEpY3DVtBc/ykMGP4F+puQcOvJ/DOPajrcd2djxKCG6iCm1Fj6PUatpATcKL1RA/CPQhj
	CfaaU3xQAkSv59wFOvkud7VaK+YTp4b/9dy4tFPtwlNlvXMLiDHbgJCV/3fDQFagEooSzblbdI0St
	8hNbmf+aX3NtaurSp9TOq1q9o58Jc2zSHZX3VuFl48ZHnEOnqwy14HGu9hqBRv8i0vPKejfH5zZfS
	PUPRKQy+KTSUNqL0/sSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWRa-00000002FWx-3amB;
	Fri, 18 Dec 2026 11:48:14 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWRU-00000002FV6-3z4i
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 11:48:13 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c525b413cceso328366966b.1
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594486; x=1798199286; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=heyDSt0YhsQlnCJgYZpe6/1JvrAJOPX4NmpYq1EqqLnRl856lVj40U55Qr8JxLP/7L
         AjeR8JA0jr7hK1LlqG/nlQYCZ0noNat4y5Lps+2mQMx7A6RKHtThCUWMJwFZBPsuAY1x
         /O/GYpYouGXzWT7ikCxixmPLrrISDDQXcZ92ddKxw0Rbe+vtseeqyw7lmLUBss0n7bkw
         92xL49SiG+GCae/7n56QDxAKbxKnnFqyPJbb/kGKmOd6BHmRBEqld8P7RKwahcplgtAu
         GEBhQ+Tega3n2eFIEBKG57sm730tNHReL51UtxeIZMCYrYGkM9IWAMRg/UQ016/QUFl9
         2t/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594486; x=1798199286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=jBir3Vx1ev41X/H2zqMIfc/py2XT0nAQNZjMMQU8nkTvKpMINpZ1CxkOxVayyjHi26
         qv6+wxYrF0NES3DCdMfuK7oiHvt03kUpj3sTwhBWSazjy4MFyWK5P3UmWLiUznKrsWg7
         K4D8kxJ4+ZdTXTbBrCQacHxNKk9d85ZZWb4zp4fPo8qERRQ3KSiX2hbqqwx9Ur7migsV
         l8IQTUHNACHO/eGhiSEWRma2/ZTc82n7mGS7xIaFlMXYq8Ud/Y2NHHtGbXCcjWKEJdsA
         JHqdu7SkQKDE7GijTT/qcELqeHTcWube/HVtrZMnx8H/Ob9Ba2DcgSTV0xjPbLD99vHo
         Up1w==
X-Forwarded-Encrypted: i=1; AL+hErGNLIPjpj49GJJhz7UU0I6cp3OpDBOY+Jmze6wVcbx/21cBlf2PRN1G68Ss+65B27xVOlQN85E=@lists.infradead.org
X-Gm-Message-State: AB4q+uHNw3RCoEi24cfXSTm0VY/0cjhWerFmc7h839W19AyyvHt1Ruza
	HoII5FFX+hFvKPaB4ZR9snOkZ2YnnrNx4bmu7cDxWOkQs1cLyPOT5V8HLRf0D+d9yQ==
X-Gm-Gg: AZFdTZfL+gHN7LmHurJaTJdDrxw+QvKV84JCQEPEsrUx22rJ9R8hsd2z825dBEOPtno
	OPSL+RtNWmoKQq6pPLWBF9DhL1Q9hIShMvA3VbWXdHJ4x9VMoS7YTLPGAcn0TMOxRA50RnfNvsQ
	vTR8+6qftF11MvtsvNyuPZGqrpaflpyqvurOCjpEqH6ijSsOf0argaYMNbvwkvQQImfMWE9ljxC
	9cz+PIgkwsWySUjTyIBnQWD8/Qperjz4xD9Rdg+PBwGBIYc0wgdJONGzY2QoWXL5NwneMdAoono
	YnmyFTuLJn9Ckv9wt49kQPrClwF93eb1Oq/VrBUJgG2wQkd9XXO9hGZbvG35z3DaUiUPVZ7XZyG
	8m+bx1pOCeAQ1yP2sr6wsBCDjkQhE/ZFdfuFY55f1DAts5FqmVC1BT1Ac2+pYCq9KdO/DfocA5Q
	a27braorkw/aCvf1I6H8uW1KK7FuJoLUJ3tKIdD/0ipPhbgOfG7rPS4jnMygiwx92rkUn/b678f
	tqRUgTRJVs4rE5fwpU+yq6ZPIJrjrmtvsbcK0zU8u6b4lNTLJF2jMzg556swlSAHgpjosytk4zh
	ZV8M/G3kVne0uW6W3wUZu9KnGI6tWEUV6cTtTpIFjG/i01wpcEgOa0iZAIX++Ukx/2gIaSaiphZ
	BTKgIAak41UbLbmWBwNz7QvoCjDuSFkv0A80BTW24z3PiQ/DTKxPPCHPNR4s18KI9ZKzA4KoQF/
	ekukuJ0Lr/LFOO7pfEFtLxim3w9mVLcojmsa4aIhZoL54eHmwXCz7PipBwURECdlVltCTth3Pdh
	EAE8Cz6fcS7U/VvpCP02Pup3SxkcxCaM6HIMzGHeBG/m3YeGEwW4Gu6BcwU0LJnaC4BuNjl4x98
	vgwYT9gtKeceGdFwaRrR86KHGtoP5djtHDKKQ7olhkNymu6ohX+Eltte
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id 4fb4d7f45d1cf-6cb34d8fd0dmr3159062a12.7.1797594485696;
        Fri, 18 Dec 2026 03:48:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm3814084a12.7.2026.12.18.03.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:48:04 -0800 (PST)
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
Date: Fri, 18 Dec 2026 12:48:05 +0100
Message-ID: <20261218114805.1395321-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034809_038821_CF91C78C 
X-CRM114-Status: GOOD (  10.26  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

