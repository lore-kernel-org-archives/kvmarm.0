Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337737;
	b=ETIz/1KCmLe/KHNuC4gErClQJEmqSlc8Qm3EqX22UASw6yk1Ip68kzMPT2SaSjYTiBD7
	 jKChU8cdwWRCTRj5JV/adEVvE+XB1CHkS2g9fPTFgJPSQSpoaeioKWFc9KFSf16OhZBR/
	 FUJzQHaY2QUffWRZLsfKPcJyvTld0MKZXJP+hk98jieKL9ZG85GkUUaoyFxGnbIQoa3G0
	 zS/CQtzog01op4di6hX8V0TxubOyrp/Vx5LNoL4bu3PGn0KJoioX93jDPVQirJySMEgFW
	 o+yilrjpKtCFpYInnKVdbLpa07XBMmMkJLpESwCPYvUOXngJEjRY+2bD25uxrow8tWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GJh5Xa7Tv4ipnhlBGsqc9MUCpQbMPqbQpVQvQMLeZDo=;
	b=Df6+WXT8zufKb9jQIDhmI93/NP8FqwIFtiSnH4QiOfadCzEukXOzWPIV/4pTd1VnjWem
	 H3+rHdGhWeG+Z4uErMZkCyIuoVI1nXI1m6K1phE7x2+COEZqCC1uqfbVH0CH39JJd975z
	 UnF5FH9p47+jzySvC73xlh/3WENTERePEAVoGuBYUvaSx/mQ6nJG6qgFmMd2yqZ2GtVXi
	 LzY0bCRvTaXbbZ1sbOVQ/kgRyx7dAbxBKgT4widHDGojAghCwAj2h2HpAqkeqw587kvxI
	 Bt0XEavANdgUK3xZuqm7Y0uWrxkcH2A8MirLb0n/D0VuDVWPe2q6M61rW1vZ+F5ITIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gbj+rX7y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76272606A31D
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 12:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76272606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gbj+rX7y
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so1559954c88.1
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 04:28:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797337737; cv=none;
        d=google.com; s=arc-20260327;
        b=HAexlL9hBfRuX5ryiIX+UMPNhiET4qe1K9R1BDT2mcGrVPKJDSJfFNk04ts/g/wvTV
         LisZyoeOms6X67JVgKaXg6ObN9D5vQ9kjo3hVgKkFcCk6PRF1BPij7vOBnB5NjNgtyyD
         gUZjWxelz8GRo92oqRs5FGQYg9d56n1Usv/zqXZf2yd0ClnsrX7AoY9R0ZCPxApG6A0B
         e5O3Hz1RRG3zdA+N4CMO7ppvCR1uVFDnpn7edjlpbrd4qP4DaANSbJqV9HoBCKoMwlCv
         12XSxmdU7ui9E355uHVrK/eqykICSjTe+10L+f+Im0HyHK9+B4bEFo1izOctdMns1ATx
         QkzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GJh5Xa7Tv4ipnhlBGsqc9MUCpQbMPqbQpVQvQMLeZDo=;
        fh=t0Hd6z1aGWlASTnStM5klwszDBs21CmgdBfxOcaRKGU=;
        b=Tg6driogjcTKwZ+0+aQgj6voz346morzZY92G6igTINw7rziFzKVNosFjHnzJqyFjW
         6QWHuhCFNxNoUlomgy7yhKIZWQGb0eIkjSSWTueoHqoo0bbu7znieY7K7AkNym0zJ56Y
         ueK0NW84xQVS+3I6Y2lOkl6QIEZnv7SzcSKrQHnWBVUN3YEyiPorLFz5nVuRWbdwH+tH
         Ijlhah8hTosFhONfUNh42Lh6n+kKa23vXOuo2rIbwHqxkavoS6ZgdBRn7IdNlO4/u7Mv
         R9IbRMOJwiZiCOYbzlKPLdqd96wlF5RotxaRaadWeZIAuW9xeTfqQGtGRK0+6TfFaxLu
         Amtw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797337737; x=1797942537; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GJh5Xa7Tv4ipnhlBGsqc9MUCpQbMPqbQpVQvQMLeZDo=;
        b=Gbj+rX7yXGaxnOiPza/waIpb+Wzp5nduWHKtY5YV2JnuRO7RW8rk4I5DvakSD0DSXj
         XyILhZXw51tem6IjqxhkESx4YTqqx7hKb5WPSjUQoW3xeNYFsnbfptoHuhG5nQFqyL4G
         5E2bzMYoWFAZaF1GH4JHy3jspFwiVnv2FS/OJAAMCtEYWT1KpLtXlGDcVI6vXmZgDwaa
         ZxwrXD9Spz5dXKuhK0/9cAVEHtC0UMQSoCtQZoVOE0sLLQiwpuyrLYSp87+b8uI25bLe
         rlJY1mrHYEqSebaklUsfxZNExT+3UcxzBs8fkDtqF9jg3T8AAX17Gj+baidtbxWA4+fj
         cDlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337737; x=1797942537;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJh5Xa7Tv4ipnhlBGsqc9MUCpQbMPqbQpVQvQMLeZDo=;
        b=k2J+1jvZlcbGiBiFmoOXO2ikAeiIBSkYY1cP/fZJGjMup65iMYEqjsDG+cJZY7bs2X
         N29xQ8jbflER71b7EJiNoAkaNYvPgX4HzwsxNtYrXKJv9wGVxjc3jhgabTD1TDPOvIOW
         VniDZ3uEfSsz5buz6v3svu4q7t3h5WYqi858K2jkJfKxczW+CLeaRkpG5KRHE/YrQcFD
         UUWb3WAYNWaAE9cUaL7yYFp/xnYlZIZM9N7z0HMf3yEOcQyDMWTjyJxmqtB/vZXyX59g
         4zJZ0XbpvlxMa+NSJQgMiLp6sYTLKOC32LGS48XtQhPxnGtQvMwGeSaUcbQ0OBguk8EN
         Lnbg==
X-Forwarded-Encrypted: i=1; AL+hErHpLhOY0crGl+DiS6Yoygi14oCp63ZHn8DyHEiRZ7DGMhTnZd9MOqLKVLPaJND/8l2wJSlJZp0=@lists.linux.dev
X-Gm-Message-State: AB4q+uF/HyDXXp2UV/BnhvKoy0QwpiDsEi/J8Bm8SI+lLLsAReegM8IM
	iE+kExgIB13bWspEVatBepIDIREn9wOEuCyh2guaEicdbRwAxVgahyp7w27rMibdTf1ZpdjrKcN
	w4Kn8DXBGDTiKNzs7UB/3hZPmWLsvI9Zax+14BN1G
X-Gm-Gg: AZFdTZfgRxeCuOP6HxP5vh6LFEk5EOJ0zam1uP5WZistx4xpcoVJCuXXakUhvzENfI+
	ekc/cg6LnCoyURadREsobO8L6LXiWGR5K80Cvmjb0lH7kT59XJHdm8OtYSspZFozabEYG4xJX5s
	2uV3JAyEAsh3pal2lZ3j/kFWcKsJJ8X7HS6yJT489z1j2pkMIAby8RTzmnkwu+AAiH4aZ42MYvH
	juHqhZJe5vNVwzVdKO8uYVF+NQmEATq0/aVwHNHH38qArikD288uUTLTbCWYe3C5o/xfoqQimdy
	IpkKikeSk+XQ1WLeR+4tJ8NCbEuFH73WUyHMAsmOu4wxSFtLVjCpuMRyNtK2FIf4GaK9ZXoBcLc
	F02Khl5sewlHcfeX0L/fg5daxphZjprY8BfpYQythxQSn2I08ko/Yzk021w==
X-Received: by 2002:a05:7022:b055:10b0:1b6:195b:e772 with SMTP id
 a92af1059eb24-1b6252bbab5mr8389694c88.22.1797337735873; Tue, 15 Dec 2026
 04:28:55 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215091156.2373660-1-fuad.tabba@linux.dev>
 <sashiko-outbox-270294@kernel.org> <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com>
In-Reply-To: <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com>
From: Quentin Perret <qperret@google.com>
Date: Tue, 15 Dec 2026 13:28:43 +0100
X-Gm-Features: Aa3M54qWeHKjNnGztPXNk6KdLlI7ZUE04xddxxU4IkhmLPEsIIBsADfFzEGy-ew
Message-ID: <CAPwzONnJ6PiChq-mSSEhJaF6XuEovSsZbeTcXjgaSkSAQ8+nAw@mail.gmail.com>
Subject: Re: [PATCH v2] KVM: arm64: Retry a protected guest's fault when a pin
 returns -ENOMEM
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, kvmarm@lists.linux.dev, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Fuad,

On Tue, Dec 15, 2026 at 10:45=E2=80=AFAM Fuad Tabba <fuad.tabba@linux.dev> =
wrote:
>
> On Tue, 15 Dec 2026 09:20:58 +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] KVM: arm64: infinite retry livelock on -ENOMEM in
> >   protected_pkvm_mem_abort()
>
> Intended, as discussed in v1 [1]. The vCPU thread can still be killed.

The original discussion was about the VMM giving pinned memory to a
pVM, but I think Sashiko's comment here is a bit different.

Running out of memory budget under memcg, or running out of
non-moveable pages in the system isn't something we can blame on the
VMM. We really shouldn't livelock the vCPUs in this situation, IMO.
So, unless there is a better way to differentiate the reasons why we
got -ENOMEM back from pin_user_pages(), we can't just outright repaint
it to 0...
