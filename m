Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597FF606A323
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRDCodbo;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NvvwsEAA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=; b=eRDCodbogIW9/+
	N0gJ1mSdhZsi7VrbVMU9yN8+VYxo7whANG0aa+b3fLurU56+CLnzNi/iUTEi352Xq7T6Bk/xLJhRX
	SmfIWIdPCujSSpYOGKZvww9o1q71mO9Np8iOJmxmgjUf9fAd1tnTdy7vUSbzN+5cesUDBM4LfTJzW
	vfsLFblbi+LNb4sGEwMxum2ghK9D0Fa097+SxdUc5pHfTKPjstPucCXXVCqdwM4sb0dInjiYPoUSo
	GQC8AhpYdPeFEdKtNzqnyVt9MVklvuxOfXSrJVFi62SU/W9tigCuKPO6Q2//oGxnmWMKCnmDiHMx3
	Vwbo1llFulM0QIHctKcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYaY-00000000CNk-3zA2;
	Sat, 26 Dec 2026 20:42:02 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYaX-00000000CNR-1KuV
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:42:02 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c59da68672dso656215366b.3
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317719; x=1798922519; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=;
        b=NvvwsEAAlLcBf0N1yyezSJPmOzM+chJKSK06Z78a13W/ObTBoph5p0FJ7AMRBmlicQ
         /TUna5fCDpn4s8qYC3MqAx38XSNe7rNHMluR9M4f3rnh5a6K5HwkhmnUoP3Ldks1PYNT
         mwzGZIHkqwBIXCZoPxoe98cerXynKHykbNr0EXUKgDbJ68/D7A7G1eYqGAwcrTH6dXkq
         Lr5Jm2yFODx2wcLUFO/9KT5tzPOLmKOXWpSgCp6CtYogj43ll93cfLSyDBDppk0VGgYS
         Yvguf+g7mlbX2SEGyK8r8tAHGnVj47nxzQT6zGq4Xcn1Lwk82eA1tlw8a5PwFljlkaNK
         hP0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317719; x=1798922519;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=;
        b=yEJX4SF7DRSCyO0SnBC/Lww9/TyP30alaTQrHjf73++KNL7fPzla4qNI23rtKdW0u/
         HPhGEdzo7jVSVJoc9DLdLvCKpJ3cNJR0xWfQvq1qQOEx0l2Xsi/iNrmIjOUIoZWExIFt
         u5u16hoCZBi+CLL9tSeQBNMITAPNe+BArf2d5/R5OazvkbowPtDecLvrZ2J0coChJ2RJ
         vIEWjj0yKu9Iv5NDfBKtR95LVmk4H/UnC8RDt1Ub8K9aOVvIQskF6ttPfumRk9xZXgt5
         7+CrRrnK/oaXhFlPNP+zrRSixCDgV2LsilF/bHmG/d0A59kkTq1MGQsfyToT7vfRpk2h
         d7/A==
X-Forwarded-Encrypted: i=1; AL+hErGzrWqTPX8jtKaNxxGUiBGYFvJjtgxxx3ycPAwJdG8DG3wwNvpWd4gPZ0JiRko0nWbaMZKfst4=@lists.infradead.org
X-Gm-Message-State: AB4q+uGDbkUH8mvCNZjuTBvvWsUUY/L7hc7TzZndcf7dgLuRnqzklWxT
	SPbUnoWhwJGugz+UMOSK+UJvSm+DtNPGMKz8BMC+3xVMy2+xj7FU1OjLdqwMMmDOPA==
X-Gm-Gg: AZFdTZccTi79mVwHHMCxYdvSio5QWLa2mGAZAQ3JUoxk3pzby0GS2CFAJq8K4PiaENg
	jGXnyVBSVSyPdxE5xB4v1TPVBvCpAhxnqhvf/pXfvdGypMoIEVtipzwiKuCyC26WOq5qFcc4wk/
	THJEB7efqkZoLPha+iN/bloCAnzp2DVo+iVIoGPa7OnnGr3i8lDuJ4q1dnHpTT+UkPEphHPwLtN
	AhmfDQG4xITHLDSXfJ5NRkjBkCN37sid3tj6MyzXEro9n9cDMK/19Od4GiFlQzLWiga02Y7lFYX
	ejFTNMyIHvOZRFjJMeoJoA7AixfsoMurRqy/10Yyq++CXMWqDdRhUq0gJFSmY1/u6jCMOYKHkIJ
	reRkQ3mox/KrbnMAkeEcNhTVglFCIMH1O+B3QLAnb3/YdxsmvZ/lOlFit6iBaUnRV3Jsn4fU60q
	9NRpAKI/xztcyRjJPw9lzRp6z4gIAn3P06oMizeOzHOcUNKV7oIrDnbQD4mweWcfC1pgKGbh64X
	ypKSZOLclohAFAwaVTyB4ZgunHRhf2favPob68anRY6uG+3csP0FFC74tESWCCiqrx6YvvVI6ZY
	hKf4BokxJ1VcDzeHPzUfVIrMHj+b6CjTe1mObSXy3b7NRo8/vQfIxkWi6tqIwoakFUxU/GdoaDh
	37zjJZAbPMv0z44Gm60eXFMv8QniIoKISXlEjOF1Haef1Z9rrIkjoJaxqRACUpA76f6YjQvU8r2
	kb6/QK7SY8hAInD8drkOyr6Pdgo6qbLP9aKD9I54TgnzGjxe04Kl/7dJEgOy/7M73eo+QQFMIjN
	rfv3hfDWsrDwfjGpiPfTbzRgqmywd2v3BPGZwvskEigxUnt/9XWE2sJpsY7Pp4DZdMfGzn6NDHc
	YzxislP7TgSQhJTzELPUhc32t3fvI4L15TWc1jS/TZdR4dyiwiHT1HgZq27eiv8hchEycAYmylg
	=
X-Received: by 2002:a17:907:1991:b0:c56:7a27:5989 with SMTP id a640c23a62f3a-c59ea80cd6cmr922467066b.18.1798317719458;
        Sat, 26 Dec 2026 12:41:59 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632746sm620386466b.49.2026.12.26.12.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:41:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/3] wifi: ath11k: select the hardware mode
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:41:57 +0100
Message-ID: <20261224-09-1251609-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_124201_382300_3ABCCFC2 
X-CRM114-Status: UNSURE (   5.20  )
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

On Tue, 22 Dec 2026 21:33:24 +0100, Julius Bairaktaris wrote:
> ath11k always takes the highest priority hardware mode the firmware [...]

I withdraw this series. Too many of my patches are pending, and this one
can wait.

Julius

