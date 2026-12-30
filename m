Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BA1606A31F
	for <ath11k@archiver.kernel.org>; Wed, 30 Dec 2026 06:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FrumC5i0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zlq4qy7D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:In-Reply-To:
	Subject:From:References:Cc:To:MIME-Version:Date:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=; b=FrumC5i0vtdYBFfEHdAtCbcqun
	MI2sRf7b3iK6M/q3okRSY2vbj34VIqj/HySutGOb3frQFfU885xOIVeKZqWGcFRAik2O1HdwiGwLx
	fDYTUqBwKXnTl/PyvZq3BPeh84CsJXel2drJf8mjfosHB2P6o/SDh2PVtWUPJB30CZ5reiJMp4MWE
	T198+DF8qfDFxqfoPO9uF44Eh0s7fqtTglO7ro0ebW/0WlHYkaJlwg03SXL9ybGZoNsGfcoMCFG12
	yZaFEE7kdqn6A3ngJz2jDkvZMR4MYbwV0kJ4XbQN6fNX/ODXVr070Hd/yQ1IsjEUXJqWbjQzi8BWF
	Ck4A2T5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinYX-000000057qf-3AzW;
	Wed, 30 Dec 2026 06:53:05 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinYU-000000057qI-0mqU
	for ath11k@lists.infradead.org;
	Wed, 30 Dec 2026 06:53:03 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8f2e8c8eadaso546781b3a.1
        for <ath11k@lists.infradead.org>; Tue, 29 Dec 2026 22:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613581; x=1799218381; darn=lists.infradead.org;
        h=content-type:in-reply-to:subject:autocrypt:from:content-language
         :references:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=;
        b=Zlq4qy7DtHINPIYD1QBJjiPubz4y+VUv6qBo668lIT1Rptfs44Glt9VF7SMbtNV6rn
         dR4/Yewii6ej4RqGELe12EeRX4/UAYKJot6qnSIuy2iRbcXc7Y2wMX+LmOFba775XWEi
         /0e54LlFcKNSfJ8G7cod1oi45dgRCZcE7cANMAAdsmiyceTFXVEckKO/oq3j2NXxdq5M
         Yjng1iljcymzFUCkjkuI+qetExCwRabDOsueVpbvZ9B8h9YDbBXs5uYy+lDp7GNpAgak
         4Jy4FY9eBuW9y9poVG+6/PW9bHWjSNLiQbN6dCev9fNKg5h1WnSVZRfmS61AfaVbfNhY
         cmOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613581; x=1799218381;
        h=content-type:in-reply-to:subject:autocrypt:from:content-language
         :references:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=;
        b=Zxbp5RK7loEJixeFRFlC/dM94+ddWzMero7p+h16nuCmDfEQ40T23EOasIlxk6diKx
         z1i7qhRtCMZUmnVvALVB7bvmf8v4ZKtDUq0slRKzdSBGYLJmMwr2V/shZhbBsfTbn9Au
         oJxRjaAnZ9a/QI/kYgnpE9vVEHvEARCLK04yKYY2ezdKS+THvVDgUMuT22OSyLCZkyyK
         Bsm7/FIMXJZMYlRirc4mDmxd/URfLkcQsWt+9ssI3tvksM1JIVB3Jxng64L6ZWoJJqd5
         EjCTMfVay1KsCmfLO3Z4HFAljAXxlxIGhYrZPjomwwWFcjuJro/p2LAvwJyExrakvBE8
         MsyA==
X-Forwarded-Encrypted: i=1; AL+hErFAkKcxbtdgSEMJTvcGZiaBcYgUj7ld0cEqH7G+UBr5egtjylurwJOR3neulei816N9jUu9jlU=@lists.infradead.org
X-Gm-Message-State: AB4q+uEV8lXyo1RZNWJDs9hcICZfb3KsGuPqf97KOyApIRHewBUzlwwB
	kQ6wHpt/O2XxVlAPioUO7jXH/K0FvZ1Ep3snx3se9p8KyiUyFMhn1Cg7
X-Gm-Gg: AZFdTZf0YbFwQpCmB9Wjon6vABZhXqbfcI4XdYLGu5Ol1TlBWZgzKos8qIfS+x7TwZD
	i8wU0oRvAkJT1c5mvif+iGAknuWppNU2tCAIfTx+CT7dUf1HudRUYMFYYQj/tOCjfe2ulO9aI14
	0LLO+174cYavZ/okuuA2ke8WxK4SwUXPgHXg8QKWKMtIAieIAV1C8e/t7ic5uUpNkKm6HHQdgqZ
	HQ2t2XJYvY6qk/JQAnY3VE561FRjktPcxfc18vX/QXZb5XjubRLydXDsOQJ3d+UrGihgMw2SMBp
	7wOtbHqScFmVxWaxIZlwKE1aVq4vrhmxxe9JBL52bariczxtTa9hbTd9SX3CN10OuQBfwS6ywNh
	Uk1vH1rwc8cEVeQbiLNiuDh3eY96j5DfNny+eusnN/hll4GpFomaVt4Vhf68M/ijOhwpYFiXT+n
	tdtXfvy8S+atBoUlyvSJAaBj7cJ2KXGYJKXU4H64y4wltaMpTpN2Ngi/iVK4qPYC9LlHOSUAqSq
	LBlhVICPpcVv1xaLuhCXr9aDF+Jo9aeV/UCXIHHXx6j7Y5kLqEHmQoWAePkAZcnraRu2mq9pXu1
	eqaO8nFw8bI4mCY95rhtxw8feR8VfiT6RZiboSowAt4WwkzXNliWeJJXKN4YM/9YwcJ3Z6+hTkq
	s/lbhY73vydCifnqg5ahehVCyGFrc6eVD4M81Fnsil20sKfk=
X-Received: by 2002:a17:90a:eb03:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3bbbb7c28ddmr14680149a91.34.1798613580720;
        Tue, 29 Dec 2026 22:53:00 -0800 (PST)
Received: from ?IPV6:2001:8003:3317:cd00:126f:d9ff:fe1b:e2ef? ([2001:8003:3317:cd00:126f:d9ff:fe1b:e2ef])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm14493382a91.12.2026.12.29.22.52.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 22:53:00 -0800 (PST)
Message-ID: <c3ef3d1e-6ee3-4045-85c2-dde210b39959@gmail.com>
Date: Wed, 30 Dec 2026 17:52:54 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: Ben van Leeuwen <thepenwing@gmail.com>
Autocrypt: addr=thepenwing@gmail.com; keydata=
 xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp5qWiRcHN
 NEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5nQGdtYWlsLmNvbT7C
 kAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZkAhsDBQsJCAcCBhUKCQgLAgQW
 AgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5OOUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr
 2FY1AQDKnb39pHhwpHHxpxegdFxTklrs1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UB
 BQEBB0DfSboch+/2+T5yAFQ+qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJ
 YSxLWKk/Pc10iKEUIGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxr
 kuADaEb8Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca DQ==
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------TA6Y7ET0dhRYixpMhTtXiVma"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_225302_243588_AD75BD4B 
X-CRM114-Status: UNSURE (   9.44  )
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------TA6Y7ET0dhRYixpMhTtXiVma
Content-Type: multipart/mixed; boundary="------------YXa0kp0jpB0xtLvr6l0omhtW";
 protected-headers="v1"; hp="clear"
Message-ID: <c3ef3d1e-6ee3-4045-85c2-dde210b39959@gmail.com>
Date: Wed, 30 Dec 2026 17:52:54 +1100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: Ben van Leeuwen <thepenwing@gmail.com>
Autocrypt: addr=thepenwing@gmail.com; keydata=
 xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp5qWiRcHN
 NEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5nQGdtYWlsLmNvbT7C
 kAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZkAhsDBQsJCAcCBhUKCQgLAgQW
 AgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5OOUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr
 2FY1AQDKnb39pHhwpHHxpxegdFxTklrs1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UB
 BQEBB0DfSboch+/2+T5yAFQ+qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJ
 YSxLWKk/Pc10iKEUIGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxr
 kuADaEb8Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca DQ==
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>

--------------YXa0kp0jpB0xtLvr6l0omhtW
Content-Type: multipart/mixed; boundary="------------LuhZNF7CLIreaeXXFN6h6jCn"

--------------LuhZNF7CLIreaeXXFN6h6jCn
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGksDQoNCkknbSBzZWVpbmcgdGhlIHNhbWUgZmFpbHVyZSBvbiBhIFRoaW5rUGFkIFAxNHMg
R2VuIDIgKDIxQTFTMEZRMDAsIEJJT1MgUjFNRVQ2MlcgMS4zMikuIE1pbmUgaXMgaHcyLjAs
IG5vdCBodzIuMS4NCg0KV2ktRmkgaXMgYSBRQ05GQTc2NSBbMTdjYjoxMTAzXSwgc3Vic3lz
dGVtIFsxN2FhOmUwYmVdLCB1c2luZyBhdGgxMWtfcGNpLiBLZXJuZWwgaXMgNy40LjAuDQoN
CldpdGggbGludXgtZmlybXdhcmUgMjAyNjEyMjQgdGhlIHByb2JlIGZhaWxzIHdpdGggbWhp
IC0xMTAgYWJvdXQgMjAgc2Vjb25kcyBhZnRlciBwb3dlci1vbiwgb24gZXZlcnkgY29sZCBi
b290LiBUaGUgZGVjb21wcmVzc2VkIGF0aDExay9XQ042ODU1L2h3Mi4wL2Ftc3MuYmluIGlz
Og0KMzU1N2E3ZGQ4YmM4MDBkZDg0NGYwNmQ3YjI0ZTMxYzA5MWQ5ZDdlYTBlM2JiOTYxNjFh
ZGYwODYyYTc1NWRlMw0KDQpJIHJlcGxhY2VkIG9ubHkgdGhhdCBmaWxlIHdpdGggdGhlIDIw
MjYxMTI0IG9uZSAoMy42NTEwLjQxLCBzaGEyNTYNCmUxMmIyM2RkYzRiOGQyZDJhMTBhNjUx
YTVkNmZkY2QwMGY2MGZjYWU4ODRkMmNmNWRhZDE3NjI3MjExZmNkZmQpLiBFdmVyeXRoaW5n
IGVsc2Ugc3RheWVkIG9uIDIwMjYxMjI0IGFuZCBrZXJuZWwgNy40LjAuIFdpLUZpIGNvbWVz
IHVwIHdpdGggaXQuIFRoZSBsb2cgc2hvd3M6DQoNCiAgIHdjbjY4NTUgaHcyLjANCiAgIGNo
aXBfaWQgMHgyIGNoaXBfZmFtaWx5IDB4YiBib2FyZF9pZCAweGZmIHNvY19pZCAweDQwMGMw
MjAwDQogICBmd19idWlsZF9pZCBXTEFOLkhTUC4xLjEtMDMxMjUtUUNBSFNQU1dQTF9WMV9W
Ml9TSUxJQ09OWl9MSVRFLTMuNjUxMC40MQ0KDQpUaGUgY2hpcF9pZCBhbmQgc29jX2lkIGRp
ZmZlciBmcm9tIHRoZSAweDEyIC8gMHg0MDBjMTIxMSBpbiB0aGUgb3JpZ2luYWwgcmVwb3J0
LCBzbyB0aGlzIG1heSBiZSBhIGRpZmZlcmVudCBjaGlwIHZhcmlhbnQgaGl0dGluZyB0aGUg
c2FtZSBmaWxlLg0KDQpJIGNhbiB0ZXN0IGEgY2FuZGlkYXRlIGZpcm13YXJlIGlmIHRoYXQg
aGVscHMuDQoNCkJlbg0KDQo=
--------------LuhZNF7CLIreaeXXFN6h6jCn
Content-Type: application/pgp-keys; name="OpenPGP_0xA11420689178B907.asc"
Content-Disposition: attachment; filename="OpenPGP_0xA11420689178B907.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP PUBLIC KEY BLOCK-----

xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp
5qWiRcHNNEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5n
QGdtYWlsLmNvbT7CkAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZk
AhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5O
OUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr2FY1AQDKnb39pHhwpHHxpxegdFxTklrs
1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UBBQEBB0DfSboch+/2+T5yAFQ+
qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJYSxLWKk/Pc10iKEU
IGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxrkuADaEb8
Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca
DQ=3D=3D
=3DjWga
-----END PGP PUBLIC KEY BLOCK-----

--------------LuhZNF7CLIreaeXXFN6h6jCn--

--------------YXa0kp0jpB0xtLvr6l0omhtW--

--------------TA6Y7ET0dhRYixpMhTtXiVma
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQQ5SWEsS1ipPz3NdIihFCBokXi5BwUCazSqRgUDAAAAAAAKCRChFCBokXi5B3/z
AP9RKYZIRAa9CZC4fmDPD+tFZ4YiEMMCWxLRVaw4Ze7JJQEA8FaXHaFZirodJ10BTjiqh3ILV/27
xidhWZgXZz4SbAw=
=soZf
-----END PGP SIGNATURE-----

--------------TA6Y7ET0dhRYixpMhTtXiVma--

