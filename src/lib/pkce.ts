/*
 *  Copyright 2024 Curity AB
 *
 *  Licensed under the Apache License, Version 2.0 (the "License");
 *  you may not use this file except in compliance with the License.
 *  You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 *  Unless required by applicable law or agreed to in writing, software
 *  distributed under the License is distributed on an "AS IS" BASIS,
 *  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *  See the License for the specific language governing permissions and
 *  limitations under the License.
 */

import crypto from 'crypto'
import {type SetCookie, stringifySetCookie} from 'cookie'
import {getTempLoginDataCookieName} from './cookieName.js'
import {encryptCookie} from './cookieEncrypter.js'

const VALID_CHARS = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
const DAY_MILLISECONDS = 1000 * 60 * 60 * 24

function generateRandomString(length = 64): string {
    const array = new Uint8Array(length)
    crypto.randomFillSync(array)
    const mappedArray = array.map(x => VALID_CHARS.charCodeAt(x % VALID_CHARS.length))
    return String.fromCharCode.apply(null, [...mappedArray])
}

function generateHash(data: string): string {
    const hash = crypto.createHash('sha256')
    hash.update(data)
    return hash.digest('base64url');
}

function getTempLoginDataCookie(codeVerifier: string, state: string, options: Omit<SetCookie, "name" | "value">, cookieNamePrefix: string, encKey: string): string {
    return stringifySetCookie({
        ...options,
        name: getTempLoginDataCookieName(cookieNamePrefix),
        value: encryptCookie(encKey, JSON.stringify({ codeVerifier, state })),
    })
}

function getTempLoginDataCookieForUnset(options: Omit<SetCookie, "name" | "value">, cookieNamePrefix: string): string {
    const cookieOptions = {
        ...options,
        expires: new Date(Date.now() - DAY_MILLISECONDS)
    }

    return stringifySetCookie({
        ...cookieOptions,
        name: getTempLoginDataCookieName(cookieNamePrefix),
        value: "",
    })
}

export {generateHash, generateRandomString, getTempLoginDataCookie, getTempLoginDataCookieForUnset}
