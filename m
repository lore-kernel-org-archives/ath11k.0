Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84ABE606A329
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hGuJQLZR;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SZs1+mS1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=; b=hGuJQLZR9R3sf2
	r9Gs4fDXyXIwoZMn8C0LXZKGPNwNm1Yfno3elGpHBY4rQnPbE03kP1AhbHu1vH0gjmDRmHlZxNVw6
	1CZoLthUkIB/Iwy2tSk3Td41mAQ7Od3PmYXknG8O5HTb/Mc7AscMmJb+nXovmdT0y8hD0DoFETXFr
	QVJkLs7CcoErD/qhkZOipxD0bvbfd+GNEcivoYMJepAk/D98c58/2o1dxxNH+aInS4pke2QqJZf10
	IlS4ZQRo+/EwOMgcZd95269uMNbt9i3Xm1ePGan+5JWj7eze/ezb0flD/NfyqTV7cHaeuApRZPfcf
	KEHyKtCWwA0HLXU8MG0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYn3-00000000DGc-0g2j;
	Sat, 26 Dec 2026 20:54:57 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYn0-00000000DGF-3Kyh
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:54:56 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c55e785b41fso676801366b.2
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318493; x=1798923293; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=;
        b=SZs1+mS1mPr5IVmiKfAY7dZigbbJh0z7/0RHE6UU7cZJ3qy80Zt+vQsNnHHbhWiYQ7
         obO0BJZj2Zj4FDbQRSy0gvYfWuA8b0B5SakYF6e5UvLspgcpIQxu41luXPUzSNrr1z6M
         NHiwUqtuLL4YI6Dhl/aC9YUDjpDTITO6i5otGLmbwGTGiOzhBsvPQWc2R8BReX4qdP91
         Wfl/CBktySgm6w63xPcDd+lti7YtXD/Vr0SsF7NyqGOsukk5RBnOsmZbVN7vJP2zHYEq
         q4KDmtqiKDFm1dgNGpgb02NG8NRP5ZiosekHhiat1UgdjrWDMJ/Hi288+JQn3vBYE+xx
         sXDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318493; x=1798923293;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=;
        b=GM0MJuIrrfbEGx1rgOvoOSIxRVx7A26VZ2nmq6BLu+oCTXXEvJOXJ6xGD1rp18lynl
         cmAxt2q7W6N/2ttHmpZ2NcbzzShwPt+CiBNRc7xpup5XSJfdHRtY45Had6n5JyvSXGtM
         NbFeHiAZAfcuN748HJtQMRVatRs2MtVKPDFACMFpYpUeRjjvx43b2xWaLPGY2KASUHcF
         aSObjHMTa80yicWutcOlLeOf8TDSpybVuCdqH1BFGbgfPgymOWEObPY8IvHqhjkdEbrK
         As6FSP120tp9hyFGwo6x81aNZ0WuwYWjjKYxw3SCWqxzQ/ffVuNdjM1PXe4P6EuNo7FF
         KTeQ==
X-Forwarded-Encrypted: i=1; AL+hErHn9GM/dK/J4HuRBt1L2PH9H2NdTFEW/RgLLk5saRtrlBaYkogd6xRdOPexBEzAKq4a/hU8WV8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHfvzMQsJw7TIXegL1Nqk4Ce163TMUmrvnRG5C/9avkLOu8KpTT
	xuibO38ZbIBbrDM9v+ewaj+wTJNgqPCJbVArhsxE5o32IxkRD9pyjf25Dqit03d37A==
X-Gm-Gg: AZFdTZeCLY3BNXWLN5RFMNwEMWdP6Mdg3hktwjkWZS6vNZTngGS/rCx3OZaYaaKNpjI
	h9/8LQrDr3wILMjcIUFhhqCziEZVvXBYyYsjD4xnfHpb8rg4RWuyMiPN+RjOr0elGVw8ruAy9ca
	q0xbxRweFOBdBrD2scEcLkud48hgTH2Bv/M+rP4YesLaTNZmeDXAFEjU3UMDFlqrBTSTh1rfovC
	gKe6DAMowjQJuDhWtM1CuBW6dk7ujsTOjwaVzo4dfh18Ebscj1VDtD0wbUcWglQ4yUdI/XnFiJB
	Je1fdBOnrTKVnwA49rMVjCgbnP2DOgTRjCSW0DA1IbvcuFhm9RsbC1Fo/ZnJMeErboriCYA/Mzt
	hPKfCVFh+ONSWA3devyfZzYV8vTer12RRtRY2gj19I7Q/iaAoxb+Mdl7cXgWzLV3+drC8o3zZRf
	y/GOjcBhntCpzINMMO3ssFbebeeqEOGsuv898865wrNHkc1vXaQP02HVlRNYf+LhyuaV2JrFujI
	Luqm+xJQr4ZTz+90bI0pVQaigz1dkJ0Ct0TjWywcT580QGemWmcm1/xVS5q1JX91vSZ0oOKZx7v
	qMZOKste/fzpQF52pL20LnwAwLMccvmQyBT2Zh/c8jw/36VnoFgiVGV4EWXZkEbMBqfXH8Gj5OF
	XRIkRF2HM7XZKRadOm8PH/bcZXRbWHFQa1GlsrdfEz3aJESIf1MMbnZNbuXc/Gwy5y4RhwqzJdu
	u/xIBfGUU2YDXvfyzngwIJfU/aiadesekOIQ7I3R9zm993tt5CkP47GzTgluYKHqCUG6e62cJRJ
	QqtOsmzUXLi5iJI/ZXAF0OT5MkJSH6XacHWducQ23kxFFq3LPQScynYg+JuxQIOcs+PJzYOmCn7
	ZvurqpLa5gXj0DUqdzSBH89Az+wTarZXrjfPoKKyRUidredCpGSeSKypuEbzaFwgOinhAB6HRMY
	=
X-Received: by 2002:a17:907:3e9d:b0:c52:1b7a:5e57 with SMTP id a640c23a62f3a-c59ea5d8257mr996216466b.4.1798318492800;
        Sat, 26 Dec 2026 12:54:52 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm644434266b.7.2026.12.26.12.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:54:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: baochen.qiang@oss.qualcomm.com, ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] wifi: ath11k: guard copy engine access against a cleared srng
In-Reply-To: <20260805192129.61113-1-julius@bairaktaris.de>
References: <20260805192129.61113-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:54:51 +0100
Message-ID: <20261224-14-1140997-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_125454_850049_162B7A75 
X-CRM114-Status: UNSURE (   5.99  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 05 Aug 2026 21:21:28 +0200, Julius Bairaktaris wrote:
> ath11k_core_reconfigure_on_crash() zeroes the ring list with [...]

I withdraw this patch. Baochen is right that the copy engine code should
not check the fields of a HAL ring.

Julius

