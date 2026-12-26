Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE865606A31A
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T9CbTGei;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=myFDLpZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=; b=T9CbTGeiJkhqOt
	e6FawCGYxWpWIWrKHaP+/IbIWFHuWHQLkHlMNY3JV2WX9PsimLKz7QJiYMYrh6/SJ4t8Y2yaVFt7k
	+MlvaXDnzyJMYDi7lSWZpg7ZnwMU5ddp0MvwiBAL/n1xEWCgzav+g3/ez3mzL1djZQ50cQzaWwvQ4
	dNOue8xJ4fulI4TKZjq30ynIJUOwr0iS7kAQQ5M/L1TpUf0viJtmyzHUjLhm6I2XohWPZW3ZdNue+
	z+tR4ypckGL7tuoTLLwHZl80I0JUDJpskSAXFBX0TYCu1vwd1ah1z2nHNi2YoUgS7Ya86HHJcDhP/
	yOdravI7hNIonC/vMbgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYLS-00000000B5e-1K5j;
	Sat, 26 Dec 2026 20:26:26 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYLP-00000000B4f-2cIl
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:26:24 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c559e9bf774so547059866b.2
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316782; x=1798921582; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
        b=myFDLpZoDBaSBG2FVVRNT0dh1ODSau5rEAt9ElubwTyq84GUPxtg4EirnoPNmewkfN
         3TuPJXATkCO77qY3BUZpsxzXsYOESOf3ajYFIW4MdHW0vp/Zua0lEdi0JmSwJJqAkxVP
         JvIQoSg3uGX1k3SAE1zlPYhqAubmYyZxTI52xxCl6KIxF/RvPAEErTlUmWXGDGBNY1Xm
         vydtcVDyk/L6mQKNQpXhF3OMKDnJ2WFIVruB4Kv+lITAd+YTp2V/n2ywgMfS0pOf/31i
         rwmOq/Z37IJX1Sukn3lHvKUonbccmKGns+7k0tF0gvVL4tZqxPi/cjSFbrlPSKBD7q/L
         jyDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316782; x=1798921582;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
        b=UUdsj41UuO5XeqTij5+G+BiBgNWwOR60NdauDp8zODyQZxjTRTLAOdmO4moRv6R5kb
         32HPBB8Cq6szxRR3sUnNMUK3ofHSnXoJ4UzNnEh4ncnJVrsCkI3OdU1X75IfBbcvTDGn
         VTli0c81OE01v+wgyt5AXxQsrZfUSgO6P0dNUC0ANSQdyW588Uxz50V7kgiY36iINF2O
         aSDR4kVUgv6+chgrZP66mH2PJdHDwRGWQ4xxgxYLwJW8+W7PFle+BMjru/NQ94wcINhr
         1ssODAo/byuUAs43tUCli6kzCS9hxWmX4wGriJ4BcpCurL951FjNQyS/czp8rW/hNsr0
         VPoQ==
X-Forwarded-Encrypted: i=1; AL+hErEAZUZCRaLq/d7IPFSh3yaPYCDkIxg1DFBzubHA4uvp4P9DeEozEvLA27NJcSyUNji29yTG6nI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEPgh2PqBEmm92ppJ2y2MqMFpehWQbyoJ5ONc13s7r/qj23Xv+h
	oZWkCN+X/SReGwN2PZYVpH50dqEdZN/5uk9JAfuCiaiuWOgUP+fGA1QelRplZQczPA==
X-Gm-Gg: AZFdTZdd4lHHSg0S834HtpmBaKyLpByojFVGWoR7CD0/Wsg6yw4Z53dcoDhm96GxODq
	1LwvNyF/YOhHIffKZ3gNopx9Tp13yGrtuQ5sZ0PAMGCbQk0vkYmDbVr8fZzC+zL6+Pl3dcNEA8t
	qeGm0kNKeiKSEQLKf5JzdLsBHzIAftfNA22sCitBac3BVFFKsJ610KuB+kDwv6odTrOqMgPioyd
	QAWNLdUoP7pz/XRE7/n2oqhQrJV7PuAw019PDTUKoYVKKlCrExCpTalhjJI+vF0Q+vKh6tfg1gW
	J6D7PrSgJlOav1Y0w6WBbuTVQVwhjbRMNlyBrRgxbq3QH740ckf8LU0KC//ldF1l1ISt9okqpQm
	gZq2tM2g5FYjQHZQcwJRvPppU6W8v37F3bpKCTNx5S29tkphqJMTNnGEQkRQVDAga4roTrB6Iaa
	/hNqeLoQk3op7tdAaQjPYcjOUIV2VLUhkYOUKdaZ75vLnVMdT5KlbynVaHJDrTqgpQ7tMLBLuo6
	51zz9bfZijPOz99zV2yihl8LIjMPuSfr4uDo7XL0gRHgf0kGsl1Wdngm/exNchUIqcT2ERtsYgi
	UGs3P+U8GNJYUqRGcaWO+Zee2ib4NSkS3jugONGB5yQ7zi1sokPUR4H1xB7rCJifGQ/LMM0mCII
	EM5ysTEXb3GJ3PSEm4eF3QwhlNZPVOomgF4tWA7RWjkCtCjRmFvcGrvLhD73k6HOiG2T/jD0nXk
	csGgP16/OkDyZStx9txeX1E45HTP2Qg6s2DLfPtB+mJDFTIyHw69HO04nO2OKj9NeYwxODymoiP
	zhkWy4ZO7ffa/n8rWQmaRV5C8xsrZRYmZxvCU2bUHZqr2uTz9iuo5wDaAveQY1HEuCq6L0B4ZN2
	qT8W5CReKfAM7txmDBZji9M4m4xymPyhGSgDOVV0Mty6IVE/B6I/Te83HGJ1kO9cDT7IsGA/fpc
	=
X-Received: by 2002:a17:906:478c:b0:c56:b12c:c538 with SMTP id a640c23a62f3a-c59ea81a87amr965544866b.29.1798316781607;
        Sat, 26 Dec 2026 12:26:21 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm628778466b.22.2026.12.26.12.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:26:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/5] wifi: ath11k, ath12k: RX fixes, part 2
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:26:20 +0100
Message-ID: <20261224-04-1251956-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_122623_715111_45DA2FCB 
X-CRM114-Status: UNSURE (   4.46  )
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

On Wed, 23 Dec 2026 07:37:34 +0100, Julius Bairaktaris wrote:
> These are RX fixes for ath11k and ath12k on top of "wifi: ath11k, [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius

