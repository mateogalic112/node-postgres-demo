export interface UploadPayload {
  file: { buffer: Buffer; mimetype: string; originalname: string };
  key: string;
}

export interface FilesService {
  uploadFile(payload: UploadPayload): Promise<string | null>;
}
